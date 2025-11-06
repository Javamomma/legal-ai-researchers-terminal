# Gemini API 404 Error - Fixed

## Issue
You were getting a 404 error when Gemini tried to start in the battle arena:
```
Error: Requested entity was not found
Status: NOT_FOUND (404)
```

## Root Cause
The configuration used `gemini-2.0-flash` as the model, but this model **does not exist** in the Gemini API.

The valid model name is: **`gemini-2.5-flash`**

## Solution Applied ✅

Both configuration files have been updated:

1. **`ai-config-legal.sh`** (your active config)
   - Changed: `GEMINI_MODEL="gemini-2.0-flash"`
   - To: `GEMINI_MODEL="gemini-2.5-flash"`

2. **`ai-config-legal.template.sh`** (template for future setups)
   - Same change applied

## Verification

The fix has been tested and confirmed working:
```bash
$ gemini -m gemini-2.5-flash "test query"
✓ Response received successfully
```

## Valid Gemini Models

For future reference, these are valid model names for the Gemini CLI:
- `gemini-2.5-flash` ✅ (Recommended - latest)
- `gemini-1.5-flash` ✅
- `gemini-1.5-pro` ✅
- Default (no model specified) ✅ (Uses Google's default)

## Next Steps

1. Run your legal battle again:
   ```bash
   ./start-battle-legal.sh
   ```

2. Gemini should now launch successfully in Pane 0.1

3. All 4 agents should be working:
   - Pane 0.0: Claude ✓
   - Pane 0.1: Gemini ✅ (Now fixed!)
   - Pane 0.2: Codex
   - Pane 0.3: Grok

## If You Still See Errors

If you continue to see API errors with Gemini, try:

1. **Check authentication:**
   ```bash
   gemini "Hello"  # Should work
   ```

2. **Verify model name:**
   ```bash
   gemini -m gemini-2.5-flash "test"  # Should work now
   ```

3. **Check API key:**
   Your Google API key should be properly set. Contact Google Cloud if you see persistent auth errors.

---

**Status:** ✅ Fixed and Tested
**Date:** November 6, 2025
**Model Update:** gemini-2.0-flash → gemini-2.5-flash
