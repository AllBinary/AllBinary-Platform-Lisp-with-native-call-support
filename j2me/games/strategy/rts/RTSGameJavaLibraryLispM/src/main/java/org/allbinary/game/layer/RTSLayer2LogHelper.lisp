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

(defclass RTSLayer2LogHelper (JObject)
  ())

(defvar RTSLayer2LogHelper.jcell_instance :jnone)
(defun RTSLayer2LogHelper.jstatic_instance ()
  (when (eq RTSLayer2LogHelper.jcell_instance :jnone) (setf RTSLayer2LogHelper.jcell_instance (RTSLayer2LogHelper.jnew_0)))
  RTSLayer2LogHelper.jcell_instance)
(defun (setf RTSLayer2LogHelper.jstatic_instance) (value) (setf RTSLayer2LogHelper.jcell_instance value))

(defun RTSLayer2LogHelper.jnew_0 ()
  (let ((this (make-instance 'RTSLayer2LogHelper)))
    (RTSLayer2LogHelper.jinit_0 this)
    this))

(defun RTSLayer2LogHelper.jinit_0 (this)
  this)

    
(defun RTSLayer2LogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RTSLayer2LogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_steeringUp_1) (defgeneric jm_steeringUp_1 (this p1)))
(defmethod jm_steeringUp_1 ((this RTSLayer2LogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_steeringFireOrStop_1) (defgeneric jm_steeringFireOrStop_1 (this p1)))
(defmethod jm_steeringFireOrStop_1 ((this RTSLayer2LogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_buildingAbove_1) (defgeneric jm_buildingAbove_1 (this p1)))
(defmethod jm_buildingAbove_1 ((this RTSLayer2LogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_buildingChaseLeft_2) (defgeneric jm_buildingChaseLeft_2 (this p1 p2)))
(defmethod jm_buildingChaseLeft_2 ((this RTSLayer2LogHelper) _pathFindingLayerInterface _angle)
  (declare (ignorable this _pathFindingLayerInterface _angle))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_buildingChaseRight_2) (defgeneric jm_buildingChaseRight_2 (this p1 p2)))
(defmethod jm_buildingChaseRight_2 ((this RTSLayer2LogHelper) _pathFindingLayerInterface _angle)
  (declare (ignorable this _pathFindingLayerInterface _angle))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_buildingDown_1) (defgeneric jm_buildingDown_1 (this p1)))
(defmethod jm_buildingDown_1 ((this RTSLayer2LogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_buildingChaseDown_2) (defgeneric jm_buildingChaseDown_2 (this p1 p2)))
(defmethod jm_buildingChaseDown_2 ((this RTSLayer2LogHelper) _pathFindingLayerInterface _angle)
  (declare (ignorable this _pathFindingLayerInterface _angle))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_buildingChaseUp_2) (defgeneric jm_buildingChaseUp_2 (this p1 p2)))
(defmethod jm_buildingChaseUp_2 ((this RTSLayer2LogHelper) _pathFindingLayerInterface _angle)
  (declare (ignorable this _pathFindingLayerInterface _angle))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_buildingLeft_0) (defgeneric jm_buildingLeft_0 (this)))
(defmethod jm_buildingLeft_0 ((this RTSLayer2LogHelper))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_buildingRight_0) (defgeneric jm_buildingRight_0 (this)))
(defmethod jm_buildingRight_0 ((this RTSLayer2LogHelper))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))


(JR.classPackage "RTSLayer2LogHelper" "org.allbinary.game.layer")

