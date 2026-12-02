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
;;;; package org.allbinary.game.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathFindingInfoFactory (BasePathFindingInfoFactory)
  ())

(defvar PathFindingInfoFactory.jcell_instance :jnone)
(defun PathFindingInfoFactory.jstatic_instance ()
  (when (eq PathFindingInfoFactory.jcell_instance :jnone) (setf PathFindingInfoFactory.jcell_instance (PathFindingInfoFactory.jnew_0)))
  PathFindingInfoFactory.jcell_instance)
(defun (setf PathFindingInfoFactory.jstatic_instance) (value) (setf PathFindingInfoFactory.jcell_instance value))

    
(defun PathFindingInfoFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PathFindingInfoFactory.jstatic_instance)))))

    
(defun PathFindingInfoFactory.jnew_0 ()
  (let ((this (make-instance 'PathFindingInfoFactory)))
    (PathFindingInfoFactory.jinit_0 this)
    this))

(defun PathFindingInfoFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasePathFindingInfoFactory" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstancePathFindingInfo_2) (defgeneric jm_getInstancePathFindingInfo_2 (this p1 p2)))
(defmethod jm_getInstancePathFindingInfo_2 ((this PathFindingInfoFactory) _geographicMapInterface _graphArray)
  (declare (ignorable this _geographicMapInterface _graphArray))
  (let (_commonStrings _pathFindingInfo)
  (declare (ignorable _commonStrings _pathFindingInfo))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 (slot-value _commonStrings 'f_START) this (slot-value _commonStrings 'f_GET_INSTANCE))
        (setf _pathFindingInfo (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactoryBase.jnew_0) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (jm_init_0 (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0))
        (jm_init_3 this _geographicMapInterface _pathFindingInfo _graphArray)
        (return-from jreturn _pathFindingInfo))))
(JR.inheritStatics "PathFindingInfoFactory" "BasePathFindingInfoFactory")


(JR.classPackage "PathFindingInfoFactory" "org.allbinary.game.media.graphics.geography.map.racetrack")

