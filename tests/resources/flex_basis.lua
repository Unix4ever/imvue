local asserts = require 'asserts'
result = {
  success = false
}

imvue = ImVue.new({
  runTest = function(self)
    asserts.equal(self._refs.container.size.x, 300)
    -- flex-grow: 1 -> share of the space left after the bases
    asserts.equal(self._refs.element1.size.x, 50)
    -- flex-grow: 2 -> two shares of the space left after the bases
    asserts.equal(self._refs.element2.size.x, 100)
    -- fixed flex-basis without growing
    asserts.equal(self._refs.element3.size.x, 60)
    -- flex-grow on top of a flex-basis
    asserts.equal(self._refs.element4.size.x, 90)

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
          style = 'flex-basis: 60px'
        },
        {
          style = 'flex-grow: 1; flex-basis: 40px'
        }
      }
    }
  end
})

return imvue