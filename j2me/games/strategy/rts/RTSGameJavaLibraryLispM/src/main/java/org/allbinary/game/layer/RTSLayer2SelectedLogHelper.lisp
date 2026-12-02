;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RTSLayer2SelectedLogHelper (RTSLayer2LogHelper)
  ((f_logUtil :initform nil)
   (f_TRACK_TO_FIRE_OR_MOVE :initform nil)
   (f_BUILDING_CHASE :initform nil)))

(defvar RTSLayer2SelectedLogHelper.jcell_instanceC :jnone)
(defun RTSLayer2SelectedLogHelper.jstatic_instanceC ()
  (when (eq RTSLayer2SelectedLogHelper.jcell_instanceC :jnone) (setf RTSLayer2SelectedLogHelper.jcell_instanceC (RTSLayer2SelectedLogHelper.jnew_0)))
  RTSLayer2SelectedLogHelper.jcell_instanceC)
(defun (setf RTSLayer2SelectedLogHelper.jstatic_instanceC) (value) (setf RTSLayer2SelectedLogHelper.jcell_instanceC value))

(defun RTSLayer2SelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'RTSLayer2SelectedLogHelper)))
    (RTSLayer2SelectedLogHelper.jinit_0 this)
    this))

(defun RTSLayer2SelectedLogHelper.jinit_0 (this)
  (JR.superInit "RTSLayer2LogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_TRACK_TO_FIRE_OR_MOVE) "trackTo:fireOrMove")
    (setf (slot-value this 'f_BUILDING_CHASE) "buildingChase")
  this)

    
(defun RTSLayer2SelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RTSLayer2SelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_steeringUp_1) (defgeneric jm_steeringUp_1 (this p1)))
(defmethod jm_steeringUp_1 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " steering - Up")) this (slot-value this 'f_TRACK_TO_FIRE_OR_MOVE)))))

    
(unless (fboundp 'jm_steeringFireOrStop_1) (defgeneric jm_steeringFireOrStop_1 (this p1)))
(defmethod jm_steeringFireOrStop_1 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " steering - Fire/All Stop")) this (slot-value this 'f_TRACK_TO_FIRE_OR_MOVE)))))

    
(unless (fboundp 'jm_buildingAbove_1) (defgeneric jm_buildingAbove_1 (this p1)))
(defmethod jm_buildingAbove_1 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " Building Above")) this (slot-value this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingChaseLeft_2) (defgeneric jm_buildingChaseLeft_2 (this p1 p2)))
(defmethod jm_buildingChaseLeft_2 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface _angle)
  (declare (ignorable this _pathFindingLayerInterface _angle))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " steering - Going Left: ") _angle)) this (slot-value this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingChaseRight_2) (defgeneric jm_buildingChaseRight_2 (this p1 p2)))
(defmethod jm_buildingChaseRight_2 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface _angle)
  (declare (ignorable this _pathFindingLayerInterface _angle))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " steering - Going Right: ") _angle)) this (slot-value this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingDown_1) (defgeneric jm_buildingDown_1 (this p1)))
(defmethod jm_buildingDown_1 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " Building Below")) this (slot-value this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingChaseDown_2) (defgeneric jm_buildingChaseDown_2 (this p1 p2)))
(defmethod jm_buildingChaseDown_2 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface _angle)
  (declare (ignorable this _pathFindingLayerInterface _angle))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " steering - Going Down: ") _angle)) this (slot-value this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingChaseUp_2) (defgeneric jm_buildingChaseUp_2 (this p1 p2)))
(defmethod jm_buildingChaseUp_2 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface _angle)
  (declare (ignorable this _pathFindingLayerInterface _angle))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " steering - Going Up: ") _angle)) this (slot-value this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingLeft_1) (defgeneric jm_buildingLeft_1 (this p1)))
(defmethod jm_buildingLeft_1 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " Building Left")) this (slot-value this 'f_BUILDING_CHASE)))))

    
(unless (fboundp 'jm_buildingRight_1) (defgeneric jm_buildingRight_1 (this p1)))
(defmethod jm_buildingRight_1 ((this RTSLayer2SelectedLogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _pathFindingLayerInterface)) " Building Right")) this (slot-value this 'f_BUILDING_CHASE)))))
(JR.inheritStatics "RTSLayer2SelectedLogHelper" "RTSLayer2LogHelper")


(JR.classPackage "RTSLayer2SelectedLogHelper" "org.allbinary.game.layer")

