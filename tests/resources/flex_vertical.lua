local asserts = require 'asserts'
result = {
  success = false
}

imvue = ImVue.new({
  runTest = function(self)
    asserts.equal(self._refs.container.size.y, 300)
    asserts.equal(self._refs.element1.size.y, 100)
    asserts.equal(self._refs.element2.size.y, 200)
    asserts.equal(self._refs.element3.size.y, 0)

    result.success = true
  end,
  data = function()
    return {
      elements = {
        {
          style = 'flex-grow: 1'
        },
        {
          style = 'flex-grow: 2'
        },
        {
          style = 'flex-grow: 0'
        }
      }
    }
  end
})

return imvue