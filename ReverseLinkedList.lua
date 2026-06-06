-- Definition for singly-linked list.
ListNode = {}
ListNode.__index = ListNode

function ListNode:new(val, next)
    local node = setmetatable({}, ListNode)
    node.val = val or 0
    node.next = next or nil
    return node
end

-- Function to reverse a singly-linked list.
-- @param head ListNode
-- @return ListNode
function reverseList(head)
    local prev = nil
    local curr = head

    while curr do
        -- Save next node
        local nextTemp = curr.next
        -- Reverse pointer
        curr.next = prev
        -- Step forward in the list
        prev = curr
        curr = nextTemp
    end

    -- prev is new head
    return prev
end

-- Helper to build a linked list from a Lua table of values
-- and return the head node.
function buildList(vals)
    local dummy = ListNode:new(0)
    local tail = dummy
    for _, v in ipairs(vals) do
        tail.next = ListNode:new(v)
        tail = tail.next
    end
    return dummy.next
end

-- Helper to convert linked list back to a Lua table for easy printing
function listToTable(head)
    local t = {}
    local curr = head
    while curr do
        table.insert(t, curr.val)
        curr = curr.next
    end
    return t
end

-- Example usage
local head = buildList({1, 2, 3, 4, 5})
print("Original list:", table.concat(listToTable(head), " -> "))

local reversed = reverseList(head)
print("Reversed list:", table.concat(listToTable(reversed), " -> "))
