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

(defclass DynamicRaceTracksPathPrinter (RaceTracksPathPrinter)
  ((f_logUtil :initform nil)))

(defun DynamicRaceTracksPathPrinter.jnew_0 ()
  (let ((this (make-instance 'DynamicRaceTracksPathPrinter)))
    (DynamicRaceTracksPathPrinter.jinit_0 this)
    this))

(defun DynamicRaceTracksPathPrinter.jinit_0 (this)
  (JR.superInit "RaceTracksPathPrinter" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_printAllPaths_3) (defgeneric jm_printAllPaths_3 (this p1 p2 p3)))
(defmethod jm_printAllPaths_3 ((this DynamicRaceTracksPathPrinter) _raceTrackGeographicMapInterfaceFactoryInterface _pathFindingInfo _size)
  (declare (ignorable this _raceTrackGeographicMapInterfaceFactoryInterface _pathFindingInfo _size))
  (let (_geographicMapInterface _list _index _commonStrings)
  (declare (ignorable _geographicMapInterface _list _index _commonStrings))
    (block jreturn
        (handler-case (progn
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _geographicMapInterface (jm_getTrackInstance_1 _raceTrackGeographicMapInterfaceFactoryInterface (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) _index)))
                (setf _list (jm_createList_4 (PathGenerator.jm_getInstance_0) _geographicMapInterface (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) _pathFindingInfo 10))
                (JR.println (JR.concat "Track " (JR.str _index)))
                (jm_printPaths_1 this _list))
                    (setf _index (JR.i32 (+ _index 1)))))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_PROCESS) _e)))))))
(JR.inheritStatics "DynamicRaceTracksPathPrinter" "RaceTracksPathPrinter")


(JR.classPackage "DynamicRaceTracksPathPrinter" "org.allbinary.game.media.graphics.geography.map.racetrack")

