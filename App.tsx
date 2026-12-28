import { useEffect, useState } from 'react';
import { LoginPage } from '@/components/LoginPage';
import { OtpPage } from '@/components/OtpPage';
import { IdentityPage } from '@/components/IdentityPage';
import { VotingPage } from '@/components/VotingPage';
import { SuccessPage } from '@/components/SuccessPage';
import { AlreadyVotedPage } from '@/components/AlreadyVotedPage';
import { ResultsPage } from '@/components/ResultsPage';
import { SecurityBanner } from '@/components/SecurityBanner';
import { AdminLoginPage } from '@/components/AdminLoginPage';
import { AdminPage } from '@/components/AdminPage';
import type { AppStage } from '@/lib/types';
import { votingApi, type Party } from '@/lib/api';

export default function App() {
  const [stage, setStage] = useState<AppStage>('login');
  const [adminToken, setAdminToken] = useState('');
  const [voterId, setVoterId] = useState('');
  const [maskedEmail, setMaskedEmail] = useState('');
  const [demoOtp, setDemoOtp] = useState('');
  const [voterName, setVoterName] = useState('');
  const [voterDob, setVoterDob] = useState('');
  const [votedParty, setVotedParty] = useState<Party | null>(null);
  const [blockIndex, setBlockIndex] = useState<number | undefined>();
  const [blockHash, setBlockHash] = useState<string | undefined>();
  const [securityAlert, setSecurityAlert] = useState<string | null>(null);
  const [alreadyVotedAlert, setAlreadyVotedAlert] = useState(false);

  // The server clock decides when results are released. Polling every second
  // changes every open voter screen to results on the first second after close.
  useEffect(() => {
    const checkElection = async () => {
      try {
        const status = await votingApi<{ election: { status: string } | null }>('election-status');
        if (status.election?.status === 'ended') {
          setStage((current) => current === 'admin' || current === 'admin-login' ? current : 'results');
        }
      } catch { /* Keep the current screen if the status service is unavailable. */ }
    };
    checkElection();
    const interval = window.setInterval(checkElection, 1000);
    return () => window.clearInterval(interval);
  }, []);

  const reset = () => {
    setStage('login');
    setVoterId('');
    setMaskedEmail('');
    setDemoOtp('');
    setVoterName('');
    setVoterDob('');
    setVotedParty(null);
    setBlockIndex(undefined);
    setBlockHash(undefined);
  };

  return (
    <>
      {securityAlert && (
        <SecurityBanner
          message={securityAlert}
          type="alert"
        />
      )}

      {stage === 'login' && (
        <LoginPage
          onLoginSuccess={(id, otp, email) => {
            setVoterId(id);
            setDemoOtp(otp);
            setMaskedEmail(email);
            setStage('otp');
          }}
          onAlreadyVoted={() => {
            setAlreadyVotedAlert(false);
            setStage('already-voted');
          }}
          onSecurityAlert={(msg) => {
            setSecurityAlert(msg);
            setTimeout(() => setSecurityAlert(null), 8000);
          }}
          onAdminAccess={() => setStage('admin-login')}
        />
      )}

      {stage === 'admin-login' && (
        <AdminLoginPage
          onAuthenticated={(token) => { setAdminToken(token); setStage('admin'); }}
          onBack={reset}
        />
      )}

      {stage === 'admin' && adminToken && (
        <AdminPage token={adminToken} onLogout={() => { setAdminToken(''); reset(); }} />
      )}

      {stage === 'otp' && (
        <OtpPage
          voterId={voterId}
          maskedEmail={maskedEmail}
          demoOtp={demoOtp}
          onVerified={(name, dob) => {
            setVoterName(name);
            setVoterDob(dob);
            setStage('identity');
          }}
          onBack={reset}
        />
      )}

      {stage === 'identity' && (
        <IdentityPage
          voterId={voterId}
          expectedName={voterName}
          expectedDob={voterDob}
          onVerified={() => setStage('vote')}
          onBack={reset}
        />
      )}

      {stage === 'vote' && (
        <VotingPage
          voterId={voterId}
          onVoted={(party, bIndex, bHash) => {
            setVotedParty(party);
            setBlockIndex(bIndex);
            setBlockHash(bHash);
            setStage('success');
          }}
          onBack={reset}
        />
      )}

      {stage === 'success' && votedParty && (
        <SuccessPage
          party={votedParty}
          blockIndex={blockIndex}
          blockHash={blockHash}
          onHome={reset}
        />
      )}

      {stage === 'already-voted' && (
        <AlreadyVotedPage
          onHome={reset}
          securityAlert={alreadyVotedAlert}
        />
      )}

      {stage === 'results' && <ResultsPage onHome={reset} onAdminAccess={() => setStage('admin-login')} />}
    </>
  );
}
