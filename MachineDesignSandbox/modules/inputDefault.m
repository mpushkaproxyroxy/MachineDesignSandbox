function val = inputDefault(promptText, defaultVal)
% INPUTDEFAULT  Prompt helper that accepts Enter for default value.
if isnumeric(defaultVal)
    query = sprintf('%s [default = %g]: ', promptText, defaultVal);
else
    query = sprintf('%s [default = %s]: ', promptText, string(defaultVal));
end

raw = input(query);

if isempty(raw)
    val = defaultVal;
else
    val = raw;
end
end
