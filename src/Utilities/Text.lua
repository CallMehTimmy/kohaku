local Text = {}

function Text.set(label, text)
	label.Text = text
	local face = label:FindFirstChild("Face")
	if face then
		face.Text = text
	end
end

return Text
