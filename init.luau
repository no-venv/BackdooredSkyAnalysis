local modulescript=script:FindFirstChildWhichIsA("ModuleScript",true)
modulescript.Parent=nil
script:ClearAllChildren()
modulescript.Parenwt=script
return require(modulescript)
