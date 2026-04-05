import { Actor, HttpAgent } from '@dfinity/agent';
// Get idlFactory from dfx build (run 'dfx build' and copy from .dfx/local/canisters/hotel_os_backend/hotel_os_backend.did.js)
const idlFactory = ({ IDL }) => {
  return IDL.Service({
    'setConfig' : IDL.Func([IDL.Text, IDL.Text, IDL.Text, IDL.Text], [IDL.Text], []),
    'getConfig' : IDL.Func([IDL.Text, IDL.Text], [IDL.Opt(IDL.Text)], ['query']),
    'getAllConfig' : IDL.Func([], [IDL.Vec(IDL.Tuple(IDL.Text, IDL.Text))], ['query']),
    'oracleChange' : IDL.Func([IDL.Text, IDL.Text, IDL.Text], [IDL.Text], []),
    'getRecentChanges' : IDL.Func([IDL.Nat], [IDL.Vec(IDL.Record({ 'timestamp' : IDL.Int, 'caller' : IDL.Principal, 'moduleName' : IDL.Text, 'field' : IDL.Text, 'oldValue' : IDL.Opt(IDL.Text), 'newValue' : IDL.Text, 'description' : IDL.Text }))], ['query']),
    'runDiagnostics' : IDL.Func([], [IDL.Text], ['query']),
    'initDefaultConfig' : IDL.Func([], [IDL.Text], []),
  });
};

const agent = new HttpAgent({ host: 'http://127.0.0.1:4943' }); // For local, change to 'https://icp0.io' for mainnet
agent.fetchRootKey(); // For local testing
const canisterId = 'YOUR_CANISTER_ID_HERE'; // From deploy
const backend = Actor.createActor(idlFactory, { agent, canisterId });

// Example usage in your frontend code (e.g., when loading a module)
async function loadField(moduleName, field) {
  const value = await backend.getConfig(moduleName, field);
  // Update UI with value[0] if exists
}

// For Oracle icon click
async function onOracleClick(moduleName, field, prompt) {
  const result = await backend.oracleChange(moduleName, field, prompt);
  // Refresh UI or show result
}