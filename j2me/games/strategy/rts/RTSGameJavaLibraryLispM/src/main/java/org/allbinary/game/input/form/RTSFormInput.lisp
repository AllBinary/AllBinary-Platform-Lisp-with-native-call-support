;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RTSFormInput (JObject)
  ((f_logUtil :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_hashtable :initform nil)
   (f_newUnconstructedRTSLayerInterfaceArray :initform nil)
   (f_groupInterfaceArray :initform nil)
   (f_selectedGeographicCellPosition :initform nil)
   (f_stickyItemSelected :initform nil)
   (f_selectedStickyItemIndex :initform 0)
   (f_selectedStickyItem :initform nil)))

    
(defun RTSFormInput.jnew_1 (_groupInterfaceArray)
  (declare (ignorable _groupInterfaceArray))
  (let ((this (make-instance 'RTSFormInput)))
    (RTSFormInput.jinit_1 this _groupInterfaceArray)
    this))

(defun RTSFormInput.jinit_1 (this _groupInterfaceArray)
  (declare (ignorable this _groupInterfaceArray))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) (JR.newArray nil 7))
    
    (setf (slot-value this 'f_selectedGeographicCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (setf (slot-value this 'f_selectedStickyItem) (ABCustomItem.jm_getNullInstance_0))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (length (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _index) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (slot-value this 'f_groupInterfaceArray) _groupInterfaceArray)
        (jm_put_2 (slot-value this 'f_hashtable) (slot-value (DirectionFactory.jm_getInstance_0) 'f_NAME) (slot-value (DirectionFactory.jm_getInstance_0) 'f_DOWN))
        (if (not (null _groupInterfaceArray))
            (progn
            (jm_put_2 (slot-value this 'f_hashtable) (slot-value (slot-value this 'f_groupCommonFactory) 'f_ID) _groupInterfaceArray)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this RTSFormInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processAtPoint_4) (defgeneric jm_processAtPoint_4 (this p1 p2 p3 p4)))
(defmethod jm_processAtPoint_4 ((this RTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point))
  (let (_index _scrollSelectionForm _item)
  (declare (ignorable _index _scrollSelectionForm _item))
    (block jreturn
        (setf _index (jm_getIndexAt_2 this _rtsPlayerLayerInterface _point))
        (if (< _index 0)
            (progn
            (return-from jreturn)))
        (setf _scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 _rtsPlayerLayerInterface))
        (setf _item (jm_get_1 _scrollSelectionForm _index))
        (if (null _item)
            (progn
            (return-from jreturn)))
        (jm_processGameSpecific_5 this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))))

    
(unless (fboundp 'jm_process_1) (defgeneric jm_process_1 (this p1)))
(defmethod jm_process_1 ((this RTSFormInput) _layerManager)
  (declare (ignorable this _layerManager))
  (let ()
    (block jreturn
        (jm_setAllBinaryGameLayerManager_1 this _layerManager))))

    
(unless (fboundp 'jm_processGameSpecific_5) (defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_processGameSpecific_5 ((this RTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processSticky_4) (defgeneric jm_processSticky_4 (this p1 p2 p3 p4)))
(defmethod jm_processSticky_4 ((this RTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point))
  (let (_index _scrollSelectionForm _item)
  (declare (ignorable _index _scrollSelectionForm _item))
    (block jreturn
        (setf _index (jm_getIndexAt_2 this _rtsPlayerLayerInterface _point))
        (if (< _index 0)
            (progn
            (return-from jreturn nil)))
        (setf _scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 _rtsPlayerLayerInterface))
        (setf _item (jm_get_1 _scrollSelectionForm _index))
        (if (null _item)
            (progn
            (return-from jreturn nil)))
        (jm_processStickyGameSpecific_5 this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processStickyGameSpecific_5) (defgeneric jm_processStickyGameSpecific_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_processStickyGameSpecific_5 ((this RTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getItemAt_2) (defgeneric jm_getItemAt_2 (this p1 p2)))
(defmethod jm_getItemAt_2 ((this RTSFormInput) _rtsPlayerLayerInterface _point)
  (declare (ignorable this _rtsPlayerLayerInterface _point))
  (let (_scrollSelectionForm)
  (declare (ignorable _scrollSelectionForm))
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Point: ") (jm_toString_1 (StringUtil.jm_getInstance_0) _point))) this "getItemAt")
        (setf _scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 _rtsPlayerLayerInterface))
        (return-from jreturn (jm_getSelectedItem_1 _scrollSelectionForm _point)))))

    
(unless (fboundp 'jm_getIndexAt_2) (defgeneric jm_getIndexAt_2 (this p1 p2)))
(defmethod jm_getIndexAt_2 ((this RTSFormInput) _rtsPlayerLayerInterface _point)
  (declare (ignorable this _rtsPlayerLayerInterface _point))
  (let (_scrollSelectionForm)
  (declare (ignorable _scrollSelectionForm))
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Point: ") (jm_toString_1 (StringUtil.jm_getInstance_0) _point))) this "getItemAt")
        (setf _scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 _rtsPlayerLayerInterface))
        (return-from jreturn (jm_getSelectedIndexForPoint_1 _scrollSelectionForm _point)))))

    
(unless (fboundp 'jm_getInstance_3) (defgeneric jm_getInstance_3 (this p1 p2 p3)))
(defmethod jm_getInstance_3 ((this RTSFormInput) _layerManager _aItem _geographicMapCellPosition)
  (declare (ignorable this _layerManager _aItem _geographicMapCellPosition))
  (let (_item _layerInterfaceFactoryInterface _cellPoint)
  (declare (ignorable _item _layerInterfaceFactoryInterface _cellPoint))
    (block jreturn
        (setf _item _aItem)
        (setf _layerInterfaceFactoryInterface (jm_getLayerInterfaceFactoryInterface_0 _item))
        (setf _cellPoint (jm_getPoint_0 _geographicMapCellPosition))
        (if (not (null _layerInterfaceFactoryInterface))
            (progn
            (jm_put_2 (slot-value this 'f_hashtable) (AllBinaryGameLayerManager.jstatic_ID) _layerManager)
            (return-from jreturn (jm_getNextInstance_4 _layerInterfaceFactoryInterface (jm_getHashtable_0 this) (jm_getX_0 _cellPoint) (jm_getY_0 _cellPoint) (jm_getZ_0 _cellPoint)))))
        (return-from jreturn (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))

    
(unless (fboundp 'jm_getSelectedGeographicCellPosition_0) (defgeneric jm_getSelectedGeographicCellPosition_0 (this)))
(defmethod jm_getSelectedGeographicCellPosition_0 ((this RTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_selectedGeographicCellPosition)))))

    
(unless (fboundp 'jm_setSelectedGeographicCellPosition_1) (defgeneric jm_setSelectedGeographicCellPosition_1 (this p1)))
(defmethod jm_setSelectedGeographicCellPosition_1 ((this RTSFormInput) _selectedGeographicCellPosition)
  (declare (ignorable this _selectedGeographicCellPosition))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Selected GeographicMapCellPosition: ") (jm_toString_0 _selectedGeographicCellPosition))) this "setSelectedGeographicCellPosition")
        (setf (slot-value this 'f_selectedGeographicCellPosition) _selectedGeographicCellPosition))))

    
(unless (fboundp 'jm_isStickyItemSelected_0) (defgeneric jm_isStickyItemSelected_0 (this)))
(defmethod jm_isStickyItemSelected_0 ((this RTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_stickyItemSelected)))))

    
(unless (fboundp 'jm_setStickyItemSelected_1) (defgeneric jm_setStickyItemSelected_1 (this p1)))
(defmethod jm_setStickyItemSelected_1 ((this RTSFormInput) _stickyItemSelected)
  (declare (ignorable this _stickyItemSelected))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_stickyItemSelected) _stickyItemSelected))))

    
(unless (fboundp 'jm_getSelectedStickyItem_0) (defgeneric jm_getSelectedStickyItem_0 (this)))
(defmethod jm_getSelectedStickyItem_0 ((this RTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_selectedStickyItem)))))

    
(unless (fboundp 'jm_setSelectedStickyItem_1) (defgeneric jm_setSelectedStickyItem_1 (this p1)))
(defmethod jm_setSelectedStickyItem_1 ((this RTSFormInput) _selectedStickyItem)
  (declare (ignorable this _selectedStickyItem))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_selectedStickyItem) _selectedStickyItem))))

    
(unless (fboundp 'jm_getSelectedStickyItemIndex_0) (defgeneric jm_getSelectedStickyItemIndex_0 (this)))
(defmethod jm_getSelectedStickyItemIndex_0 ((this RTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_selectedStickyItemIndex)))))

    
(unless (fboundp 'jm_setSelectedStickyItemIndex_1) (defgeneric jm_setSelectedStickyItemIndex_1 (this p1)))
(defmethod jm_setSelectedStickyItemIndex_1 ((this RTSFormInput) _selectedStickyItemIndex)
  (declare (ignorable this _selectedStickyItemIndex))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_selectedStickyItemIndex) _selectedStickyItemIndex))))

    
(unless (fboundp 'jm_getHashtable_0) (defgeneric jm_getHashtable_0 (this)))
(defmethod jm_getHashtable_0 ((this RTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_hashtable)))))


(JR.classPackage "RTSFormInput" "org.allbinary.game.input.form")

