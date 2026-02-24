#!/bin/bash

# Load environment variables from .env
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

echo "🚀 Iniciando deploy para o projeto: $SUPABASE_PROJECT_ID"

# Check if Supabase CLI is available via npx
if ! npx supabase --version &> /dev/null; then
  echo "❌ Supabase CLI não encontrado. Certifique-se de ter o Node.js instalado."
  exit 1
fi

# Link to the project if not already linked
echo "🔗 Vinculando ao projeto..."
npx supabase link --project-ref $SUPABASE_PROJECT_ID --password $SUPABASE_DB_PASSWORD

# Push database changes (if any)
# echo "💾 Enviando mudanças no banco de dados..."
# npx supabase db push

# Deploy edge functions
echo "⚡ Enviando Edge Functions..."
npx supabase functions deploy --project-ref $SUPABASE_PROJECT_ID

echo "✅ Deploy concluído!"
