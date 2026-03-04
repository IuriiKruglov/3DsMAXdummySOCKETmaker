(
    try(destroyDialog socketTool)catch()

    rollout socketTool "SOCKET Dummy Creator" width:320 height:370
    (
        --------------------------------------------------
        -- ??????? ??????????
        groupBox gb0 "Scope" pos:[10,10] width:300 height:60
        radioButtons rb_scope "" labels:#("Selected Objects","All Geometry") columns:1 pos:[30,30] default:1
        
        --------------------------------------------------
        -- ???
        groupBox gb1 "Naming" pos:[10,80] width:300 height:80
        radioButtons rb_nameMode "" labels:#("Prefix","Suffix") columns:2 pos:[30,105] default:1
        editText et_nameText "Text:" pos:[30,130] width:230 text:"SOCKET_"

        --------------------------------------------------
        -- ?????????????
        groupBox gb2 "Transform Options" pos:[10,170] width:300 height:60
        checkbox chk_rotate "Rotate 90° on local X" pos:[30,195] checked:false

        --------------------------------------------------
        -- ????????
        groupBox gb3 "Hierarchy" pos:[10,240] width:300 height:60
        checkbox chk_parent "Match original parent" pos:[30,265] checked:true

        --------------------------------------------------
        button btn_create "Create Dummy Copies" pos:[70,315] width:180 height:35

        --------------------------------------------------

        on btn_create pressed do
        (
            undo "Create SOCKET Dummy Copies" on
            (
                local objs = #()

                -- ????? ??????? ??????????
                if rb_scope.state == 1 then
                (
                    objs = selection as array
                )
                else
                (
                    objs = for o in geometry collect o
                )

                if objs.count == 0 then
                (
                    messageBox "No objects to process."
                    return()
                )

                for obj in objs do
                (
                    if isValidNode obj do
                    (
                        local objTM = obj.transform
                        local objParent = obj.parent
                        
                        local d = Dummy()
                        
                        -- ???
                        if rb_nameMode.state == 1 then
                            d.name = et_nameText.text + obj.name
                        else
                            d.name = obj.name + et_nameText.text
                        
                        -- ?????????
                        d.transform = objTM
                        
                        -- ????????
                        if chk_parent.checked do
                            d.parent = objParent
                        
                        d.boxsize = [10,10,10]

                        -- ??????? ? ????????? ???????
                        if chk_rotate.checked do
                        (
                            rotate d (angleaxis 90 d.transform.row1)
                        )
                    )
                )
            )
        )
    )

    createDialog socketTool
)