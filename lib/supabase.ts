
import { createClient } from '@supabase/supabase-js';

const supabaseUrl = 'https://duyszljsgywdotwxoipz.supabase.co';
const supabaseKey = 'sb_publishable_db_4hl95bWCqnstWKx7IBg_oHknRXwN';

export const supabase = createClient(supabaseUrl, supabaseKey);
