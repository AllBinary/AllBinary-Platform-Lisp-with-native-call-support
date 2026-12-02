;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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

(defclass CompositeRTSFormInput (RTSFormInput)
  ((f_rtsFormInputArray :initform nil)
   (f_itemIndex :initform nil)
   (f_isPrimaryWaypointCreator :initform nil)))

    
(defun CompositeRTSFormInput.jnew_3 (_groupInterface _isPrimaryWaypointCreator _itemIndex)
  (declare (ignorable _groupInterface _isPrimaryWaypointCreator _itemIndex))
  (let ((this (make-instance 'CompositeRTSFormInput)))
    (CompositeRTSFormInput.jinit_3 this _groupInterface _isPrimaryWaypointCreator _itemIndex)
    this))

(defun CompositeRTSFormInput.jinit_3 (this _groupInterface _isPrimaryWaypointCreator _itemIndex)
  (declare (ignorable this _groupInterface _isPrimaryWaypointCreator _itemIndex))
  (let ()
    (block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this _groupInterface)
    
    
     nil)
        (setf (slot-value this 'f_itemIndex) _itemIndex)
        (setf (slot-value this 'f_isPrimaryWaypointCreator) _isPrimaryWaypointCreator)
        (setf (slot-value this 'f_rtsFormInputArray) (JR.newArray nil 2))
        (setf (aref (slot-value this 'f_rtsFormInputArray) 0) (WaypointRTSFormInput.jnew_2 (slot-value this 'f_groupInterfaceArray) _isPrimaryWaypointCreator))
        (setf (aref (slot-value this 'f_rtsFormInputArray) 1) (UnitRTSFormInput.jnew_1 (slot-value this 'f_groupInterfaceArray)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this CompositeRTSFormInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface _size _index)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface _size _index))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _size (length (slot-value this 'f_rtsFormInputArray)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_setAllBinaryGameLayerManager_1 (aref (slot-value this 'f_rtsFormInputArray) _index) _allBinaryGameLayerManager))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_processAtPoint_4) (defgeneric jm_processAtPoint_4 (this p1 p2 p3 p4)))
(defmethod jm_processAtPoint_4 ((this CompositeRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point))
  (let (_scrollSelectionForm _index)
  (declare (ignorable _scrollSelectionForm _index))
    (block jreturn
        (setf _scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 _rtsPlayerLayerInterface))
        (setf _index (jm_getSelectedIndexForPoint_1 _scrollSelectionForm _point))
        (if (and (jm_isStickyItemSelected_0 this) (eq _associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (<= (jm_getSelectedStickyItemIndex_0 this) (aref (slot-value this 'f_itemIndex) 0))
                (progn
                (jm_processAtPoint_4 (aref (slot-value this 'f_rtsFormInputArray) 0) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point))))
            (if (> _index (aref (slot-value this 'f_itemIndex) 0))
            (progn
            (jm_processAtPoint_4 (aref (slot-value this 'f_rtsFormInputArray) 1) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)))))))

    
(unless (fboundp 'jm_processGameSpecific_5) (defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_processGameSpecific_5 ((this CompositeRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))
  (let (_commonStrings)
  (declare (ignorable _commonStrings))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat (JR.concat (JR.str (JR.i32 (+ (slot-value (CommonLabels.jm_getInstance_0) 'f_INDEX_LABEL) _index))) " > ") (JR.str (aref (slot-value this 'f_itemIndex) 0))) this (slot-value _commonStrings 'f_PROCESS))
        (if (and (jm_isStickyItemSelected_0 this) (eq _associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (<= (jm_getSelectedStickyItemIndex_0 this) (aref (slot-value this 'f_itemIndex) 0))
                (progn
                (jm_processGameSpecific_5 (aref (slot-value this 'f_rtsFormInputArray) 0) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))))
            (if (> _index (aref (slot-value this 'f_itemIndex) 0))
            (progn
            (jm_processGameSpecific_5 (aref (slot-value this 'f_rtsFormInputArray) 1) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)))))))

    
(unless (fboundp 'jm_processSticky_4) (defgeneric jm_processSticky_4 (this p1 p2 p3 p4)))
(defmethod jm_processSticky_4 ((this CompositeRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point))
  (let ()
    (block jreturn
        (return-from jreturn (jm_processSticky_4 (aref (slot-value this 'f_rtsFormInputArray) 0) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)))))

    
(unless (fboundp 'jm_processStickyGameSpecific_5) (defgeneric jm_processStickyGameSpecific_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_processStickyGameSpecific_5 ((this CompositeRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))
  (let ()
    (block jreturn
        (jm_processStickyGameSpecific_5 (aref (slot-value this 'f_rtsFormInputArray) 0) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))))

    
(unless (fboundp 'jm_getSelectedStickyItemIndex_0) (defgeneric jm_getSelectedStickyItemIndex_0 (this)))
(defmethod jm_getSelectedStickyItemIndex_0 ((this CompositeRTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getSelectedStickyItemIndex_0 (aref (slot-value this 'f_rtsFormInputArray) 0))))))

    
(unless (fboundp 'jm_isStickyItemSelected_0) (defgeneric jm_isStickyItemSelected_0 (this)))
(defmethod jm_isStickyItemSelected_0 ((this CompositeRTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_isStickyItemSelected_0 (aref (slot-value this 'f_rtsFormInputArray) 0))))))

    
(unless (fboundp 'jm_setStickyItemSelected_1) (defgeneric jm_setStickyItemSelected_1 (this p1)))
(defmethod jm_setStickyItemSelected_1 ((this CompositeRTSFormInput) _stickyItemSelected)
  (declare (ignorable this _stickyItemSelected))
  (let ()
    (block jreturn
        (jm_setStickyItemSelected_1 (aref (slot-value this 'f_rtsFormInputArray) 0) _stickyItemSelected))))

    
(unless (fboundp 'jm_getSelectedStickyItem_0) (defgeneric jm_getSelectedStickyItem_0 (this)))
(defmethod jm_getSelectedStickyItem_0 ((this CompositeRTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getSelectedStickyItem_0 (aref (slot-value this 'f_rtsFormInputArray) 0))))))

    
(unless (fboundp 'jm_setSelectedStickyItem_1) (defgeneric jm_setSelectedStickyItem_1 (this p1)))
(defmethod jm_setSelectedStickyItem_1 ((this CompositeRTSFormInput) _selectedStickyItem)
  (declare (ignorable this _selectedStickyItem))
  (let ()
    (block jreturn
        (jm_setSelectedStickyItem_1 (aref (slot-value this 'f_rtsFormInputArray) 0) _selectedStickyItem))))
(JR.inheritStatics "CompositeRTSFormInput" "RTSFormInput")


(JR.classPackage "CompositeRTSFormInput" "org.allbinary.game.input.form")

