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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SelectAdvancedRTSLayerVisitor (Visitor)
  ((f_selectedRTSLayersPlayerGameInput :initform nil)))

    
(defun SelectAdvancedRTSLayerVisitor.jnew_1 (_selectedRTSLayersPlayerGameInput)
  (declare (ignorable _selectedRTSLayersPlayerGameInput))
  (let ((this (make-instance 'SelectAdvancedRTSLayerVisitor)))
    (SelectAdvancedRTSLayerVisitor.jinit_1 this _selectedRTSLayersPlayerGameInput)
    this))

(defun SelectAdvancedRTSLayerVisitor.jinit_1 (this _selectedRTSLayersPlayerGameInput)
  (declare (ignorable this _selectedRTSLayersPlayerGameInput))
  (JR.superInit "Visitor" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_selectedRTSLayersPlayerGameInput) _selectedRTSLayersPlayerGameInput)))
  this)

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this SelectAdvancedRTSLayerVisitor) _anyType)
  (declare (ignorable this _anyType))
  (let (_selectedLayer _rtsGameLayer _assignWaypointsUtil _list _currentRTSLayer _unitLayer _index)
  (declare (ignorable _selectedLayer _rtsGameLayer _assignWaypointsUtil _list _currentRTSLayer _unitLayer _index))
    (block jreturn
        (setf _selectedLayer _anyType)
        (if (and (not (eq _selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (= (jm_getType_0 _selectedLayer) (BuildingLayer.jm_getStaticType_0)))
            (progn
            (setf _rtsGameLayer _selectedLayer)
            (setf _assignWaypointsUtil (AssignWaypointsUtil.jm_getInstance_0))
            (setf _list (jm_getSelectedBasicArrayList_0 (slot-value this 'f_selectedRTSLayersPlayerGameInput)))
            (setf _currentRTSLayer nil)
            (setf _unitLayer nil)
            (progn
                (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _currentRTSLayer (jm_get_1 _list _index))
                (if (= (jm_getType_0 _currentRTSLayer) (UnitLayer.jm_getStaticType_0))
                    (progn
                    (setf _unitLayer _currentRTSLayer)
                    (jm_setParentLayer_1 _unitLayer _rtsGameLayer)
                    (jm_set_2 _assignWaypointsUtil _unitLayer _rtsGameLayer))))
                    (setf _index (JR.i32 (- _index 1))))))))
        (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))
(JR.inheritStatics "SelectAdvancedRTSLayerVisitor" "Visitor")


(JR.classPackage "SelectAdvancedRTSLayerVisitor" "org.allbinary.game.input")

