script.on_init(function()
    local surface = game.get_surface("nauvis") 
    storage.trees = surface.find_entities_filtered{type = "tree"}  -- wait for trees table fill. Assuming at least one tree was found.
    local t = game.tick
    local t_delta = 30 * 3 -- 30 seconds from game start we will kill
    t = math.ceil(t_delta + t/20)*20
    storage.killingtimer = {}
    storage.killingtimer[t] = true
    storage.the_tree = nil -- let's try with this value
end)

script.on_nth_tick(20, function(e)
    if storage.killingtimer[e.tick] then -- time to kill has come

        -- TOO COMPLEX, Check simple script below

        --[[local trees = storage.trees
        game.print("Time to kill a random tree...")
        if not trees[storage.the_tree] then storage.the_tree = next(trees) end
        local k = 1
        while k < 16 and storage.the_tree do -- if we have trees at all and if we tried less than 15 trees this tick
            local tree = trees[storage.the_tree]
            if tree and tree.valid then
                game.print("found a tree to kill!")
                if math.random(10) == 1 then
                    game.print("Let's cut this tree!" .. k)
                    tree.damage(800, "player")
                else
                    game.print("Lucky tree will survive for now")
                end
            end
            k = k + 1
            storage.the_tree= next(trees, storage.the_tree)
        end
        storage.killingtimer[e.tick + 600] = true  
        ]]



-- MUCH MORE SIMPLE, therefore next() usage is not a problem!!!
        local tree = storage.trees[math.random(1, #storage.trees)]
        if tree and tree.valid then
            game.print("found a tree to kill!")
            tree.damage(800, "player")
        else
            game.print("We'll find another tree in 10 sec!")
            storage.killingtimer[e.tick + 600] = true            
        end
        

    end
end) 


