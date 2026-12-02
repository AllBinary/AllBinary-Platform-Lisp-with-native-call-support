;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ScrollMapPlayerGameInput (PlayerGameInput)
  ((f_inputProcessorArray :initform nil)
   (f_border :initform 0)
   (f_inputList :initform nil)
   (f_isSingleKeyProcessing :initform nil)
   (f_geographicMapInterface :initform nil)
   (f_maxBottom :initform 0)
   (f_maxRight :initform 0)
   (f_scrollMapEvent :initform nil)))

    
(defun ScrollMapPlayerGameInput.jnew_3 (_geographicMapInterface _list _playerInputId)
  (declare (ignorable _geographicMapInterface _list _playerInputId))
  (let ((this (make-instance 'ScrollMapPlayerGameInput)))
    (ScrollMapPlayerGameInput.jinit_3 this _geographicMapInterface _list _playerInputId)
    this))

(defun ScrollMapPlayerGameInput.jinit_3 (this _geographicMapInterface _list _playerInputId)
  (declare (ignorable this _geographicMapInterface _list _playerInputId))
  (let ()
    (block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this _list (BasicArrayListD.jnew_0) _playerInputId)
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_border) 150)
    
    (setf (slot-value this 'f_isSingleKeyProcessing) (or (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)) (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_PRESS))))
    
    
    
    (setf (slot-value this 'f_scrollMapEvent) (ScrollMapEvent.jnew_1 this)) nil)
        (jm_initInputProcessors_0 this)
        (setf (slot-value this 'f_geographicMapInterface) _geographicMapInterface)
        (setf (slot-value this 'f_inputList) _list)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_move_2) (defgeneric jm_move_2 (this p1 p2)))
(defmethod jm_move_2 ((this ScrollMapPlayerGameInput) _dx _dy)
  (declare (ignorable this _dx _dy))
  (let (_terrainTiledLayer)
  (declare (ignorable _terrainTiledLayer))
    (block jreturn
        (setf _terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface)))
        (jm_moveDXY_2 _terrainTiledLayer (JR.i32 (- _dx)) (JR.i32 (- _dy)))
        (jm_setDxDy_2 (slot-value this 'f_scrollMapEvent) (JR.i32 (- _dx)) (JR.i32 (- _dy)))
        (jm_fireEvent_1 (ScrollMapEventHandler.jm_getInstance_0) (slot-value this 'f_scrollMapEvent)))))

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_maxBottom) (jm_getSpecialHeight_0 this))
        (setf (slot-value this 'f_maxRight) (jm_getSpecialWidth_0 this)))))

    
(unless (fboundp 'jm_scrollMiddleX_0) (defgeneric jm_scrollMiddleX_0 (this)))
(defmethod jm_scrollMiddleX_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let (_terrainTiledLayer _displayInfo _diffX)
  (declare (ignorable _terrainTiledLayer _displayInfo _diffX))
    (block jreturn
        (setf _terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface)))
        (setf _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (jm_move_2 this (JR.i32 (- (jm_getXP_0 _terrainTiledLayer))) 0)
        (if (< (jm_getWidth_0 _terrainTiledLayer) (jm_getLastWidth_0 _displayInfo))
            (progn
            (setf _diffX (ash (JR.i32 (- (jm_getLastWidth_0 _displayInfo) (jm_getWidth_0 _terrainTiledLayer))) (- (logand 1 31))))
            (jm_move_2 this (JR.i32 (- _diffX)) 0))
            (progn
            (setf _diffX (ash (JR.i32 (- (jm_getWidth_0 _terrainTiledLayer) (jm_getLastWidth_0 _displayInfo))) (- (logand 1 31))))
            (jm_move_2 this _diffX 0))))))

    
(unless (fboundp 'jm_scrollY_1) (defgeneric jm_scrollY_1 (this p1)))
(defmethod jm_scrollY_1 ((this ScrollMapPlayerGameInput) _anchor)
  (declare (ignorable this _anchor))
  (let (_terrainTiledLayer _displayInfo _diffY)
  (declare (ignorable _terrainTiledLayer _displayInfo _diffY))
    (block jreturn
        (setf _terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface)))
        (setf _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (= _anchor (Graphics.jstatic_TOP))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) "Top" this "scrollY"))
            (if (= _anchor (Graphics.jstatic_BOTTOM))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) "Bottom" this "scrollY")
            (setf _diffY (JR.i32 (- (jm_getHeight_0 _terrainTiledLayer) (jm_getLastHeight_0 _displayInfo))))
            (jm_move_2 this 0 _diffY))
            (if (= _anchor (Graphics.jstatic_VCENTER))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) "Center" this "scrollY")
            (setf _diffY (JR.idiv (JR.i32 (- (jm_getHeight_0 _terrainTiledLayer) (jm_getLastHeight_0 _displayInfo))) 2))
            (jm_move_2 this 0 _diffY))
            (progn
            (JR.throw (JR.newException "Exception" "No Such Anchor Supported")))))))))

    
(unless (fboundp 'jm_up_0) (defgeneric jm_up_0 (this)))
(defmethod jm_up_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let (_y)
  (declare (ignorable _y))
    (block jreturn
        (setf _y (JR.i32 (- (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface))) 10)))
        (if (jm_keepOnMapMinY_1 this _y)
            (progn
            (jm_move_2 this 0 (JR.i32 (- 10))))))))

    
(unless (fboundp 'jm_down_0) (defgeneric jm_down_0 (this)))
(defmethod jm_down_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let (_y)
  (declare (ignorable _y))
    (block jreturn
        (setf _y (JR.i32 (+ (JR.i32 (- (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface))))) 10)))
        (if (jm_keepOnMapMaxY_1 this _y)
            (progn
            (jm_move_2 this 0 10))))))

    
(unless (fboundp 'jm_right_0) (defgeneric jm_right_0 (this)))
(defmethod jm_right_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let (_x)
  (declare (ignorable _x))
    (block jreturn
        (setf _x (JR.i32 (+ (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface))) 10)))
        (if (jm_keepOnMapMinX_1 this _x)
            (progn
            (jm_move_2 this 10 0))))))

    
(unless (fboundp 'jm_left_0) (defgeneric jm_left_0 (this)))
(defmethod jm_left_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let (_x)
  (declare (ignorable _x))
    (block jreturn
        (setf _x (JR.i32 (- (JR.i32 (- (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface))))) 10)))
        (if (jm_keepOnMapMaxX_1 this _x)
            (progn
            (jm_move_2 this (JR.i32 (- 10)) 0))))))

    
(unless (fboundp 'jm_initInputProcessors_0) (defgeneric jm_initInputProcessors_0 (this)))
(defmethod jm_initInputProcessors_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_UP)) (ScrollMapUpGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_DOWN)) (ScrollMapDownGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM9)) (ScrollMapRightGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM7)) (ScrollMapLeftGameInputProcessor.jnew_1 this))
        (GameInputProcessorUtil.jm_init_1 (slot-value this 'f_inputProcessorArray)))))

    
(unless (fboundp 'jm_processInputKey_1) (defgeneric jm_processInputKey_1 (this p1)))
(defmethod jm_processInputKey_1 ((this ScrollMapPlayerGameInput) _key)
  (declare (ignorable this _key))
  (let ()
    (block jreturn
        (jm_processEvent_2 (aref (slot-value this 'f_inputProcessorArray) _key) (AllBinaryGameLayerManager.jm_getNullInstance_0) (GameKeyEvent.jstatic_NONE)))))

    
(unless (fboundp 'jm_processInput_1) (defgeneric jm_processInput_1 (this p1)))
(defmethod jm_processInput_1 ((this ScrollMapPlayerGameInput) _layerManager)
  (declare (ignorable this _layerManager))
  (let (_size _key _gameKeyEvent _index)
  (declare (ignorable _size _key _gameKeyEvent _index))
    (block jreturn
        (handler-case (progn
            (setf _size (jm_size_0 (slot-value this 'f_inputList)))
            (setf _key 0)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _gameKeyEvent (jm_get_1 (slot-value this 'f_inputList) _index))
                (setf _key (jm_getKey_0 _gameKeyEvent))
                (jm_processInputKey_1 this _key))
                    (setf _index (JR.i32 (+ _index 1))))))
            (if (slot-value this 'f_isSingleKeyProcessing)
                (progn
                (jm_clear_0 this))
                (progn
                (jm_update_0 this))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_gameInputStrings) 'f_PROCESS_INPUT) _e)))))))

    
(unless (fboundp 'jm_getSpecialHeight_0) (defgeneric jm_getSpecialHeight_0 (this)))
(defmethod jm_getSpecialHeight_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let (_terrainTiledLayer _displayInfo)
  (declare (ignorable _terrainTiledLayer _displayInfo))
    (block jreturn
        (setf _terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface)))
        (setf _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (jm_getHeight_0 _terrainTiledLayer) (jm_getLastHeight_0 _displayInfo))
            (progn
            (return-from jreturn (JR.i32 (- (jm_getHeight_0 _terrainTiledLayer) (jm_getLastHeight_0 _displayInfo)))))
            (progn
            (return-from jreturn (JR.i32 (+ (JR.i32 (- (jm_getLastHeight_0 _displayInfo) (jm_getHeight_0 _terrainTiledLayer))) (jm_getCellHeight_0 _terrainTiledLayer)))))))))

    
(unless (fboundp 'jm_getSpecialWidth_0) (defgeneric jm_getSpecialWidth_0 (this)))
(defmethod jm_getSpecialWidth_0 ((this ScrollMapPlayerGameInput))
  (declare (ignorable this))
  (let (_terrainTiledLayer _displayInfo)
  (declare (ignorable _terrainTiledLayer _displayInfo))
    (block jreturn
        (setf _terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface)))
        (setf _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (jm_getWidth_0 _terrainTiledLayer) (jm_getLastWidth_0 _displayInfo))
            (progn
            (return-from jreturn (JR.i32 (- (jm_getWidth_0 _terrainTiledLayer) (jm_getLastWidth_0 _displayInfo)))))
            (progn
            (return-from jreturn (JR.i32 (+ (JR.i32 (- (jm_getLastWidth_0 _displayInfo) (jm_getWidth_0 _terrainTiledLayer))) (jm_getCellWidth_0 _terrainTiledLayer)))))))))

    
(unless (fboundp 'jm_keepOnMapMaxY_1) (defgeneric jm_keepOnMapMaxY_1 (this p1)))
(defmethod jm_keepOnMapMaxY_1 ((this ScrollMapPlayerGameInput) _newY)
  (declare (ignorable this _newY))
  (let (_y)
  (declare (ignorable _y))
    (block jreturn
        (setf _y (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface))))
        (if (> _y (JR.i32 (+ (slot-value this 'f_maxBottom) (slot-value this 'f_border))))
            (progn
            (return-from jreturn nil))
            (progn
            (return-from jreturn t))))))

    
(unless (fboundp 'jm_keepOnMapMinY_1) (defgeneric jm_keepOnMapMinY_1 (this p1)))
(defmethod jm_keepOnMapMinY_1 ((this ScrollMapPlayerGameInput) _newY)
  (declare (ignorable this _newY))
  (let (_y)
  (declare (ignorable _y))
    (block jreturn
        (setf _y (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface))))
        (if (< _y (JR.i32 (- (slot-value this 'f_border))))
            (progn
            (return-from jreturn nil))
            (progn
            (return-from jreturn t))))))

    
(unless (fboundp 'jm_keepOnMapMaxX_1) (defgeneric jm_keepOnMapMaxX_1 (this p1)))
(defmethod jm_keepOnMapMaxX_1 ((this ScrollMapPlayerGameInput) _newX)
  (declare (ignorable this _newX))
  (let (_x)
  (declare (ignorable _x))
    (block jreturn
        (setf _x (jm_getXP_0 (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface))))
        (if (< _x (JR.i32 (- (JR.i32 (- (slot-value this 'f_maxRight))) (slot-value this 'f_border))))
            (progn
            (return-from jreturn nil))
            (progn
            (return-from jreturn t))))))

    
(unless (fboundp 'jm_keepOnMapMinX_1) (defgeneric jm_keepOnMapMinX_1 (this p1)))
(defmethod jm_keepOnMapMinX_1 ((this ScrollMapPlayerGameInput) _newX)
  (declare (ignorable this _newX))
  (let (_x)
  (declare (ignorable _x))
    (block jreturn
        (setf _x (jm_getXP_0 (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface))))
        (if (> _x (slot-value this 'f_border))
            (progn
            (return-from jreturn nil))
            (progn
            (return-from jreturn t))))))
(JR.inheritStatics "ScrollMapPlayerGameInput" "PlayerGameInput")


(JR.classPackage "ScrollMapPlayerGameInput" "org.allbinary.game.input")

