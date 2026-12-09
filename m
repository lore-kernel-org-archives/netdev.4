Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806402;
	b=GZzRDEC4um7u4IEZYp26STjPYm5e7+cNmyjaLEA+HonZTHVC9gsG6uMJ/sTFbxWlYO4Y
	 OOtaDI4CWG51w5Mw52UQmJaGYkBBPQOmy+NkglkX7IsKSC2ydos6shmQ4Y+e8XWSP4X7x
	 uhyxj01k91aQTk6MLwlTVakmuKoIq3Flc3rEA1NGucgrFrypL3naY8PvKHNX/RrBF15CQ
	 YYBdX5HrnfGA2OuaWkVs/+2BmGVg4N/CIkMRr3jxX/tdM0QzGB4JnVRSE5LS7/10Gf63a
	 6ZnFnrZW39SrZIgR+cUs95TagXt6BktuPWDCXHP67VKQih3wzxsVJjt2vxiEKXAJLGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c/SiPDwjXSdj2RFka5bS4JM/8bk2mCq0lXnKiOjSVm8=;
	b=XEWNyseTYFA/089iq+25HPry4h5pZBKDyCVjMKS/O7hNcRyomzuTHfCMvYJdz8ZG6nmJ
	 a98EgX0GoXrSVFZKy/Q4dtaIMdFjEthQPOc3X3I0I3mlCglcLD2DpbROQlbpJvoujgZHU
	 jLNIdkkhSDXOADgcl14rg16TGZZduiOILLZy9RnZ5uDwE+rNaENxtNH2Vt8vJdJXCZM8x
	 W2qJAVYal12wOtECCnPcvUBAMvwN6XcWIEfX2VFGrAosmQK8U/zeCXOWU5C5afCaMZLb4
	 udGX40l4Msq6L7xJ/lid4c/tY6pkHZIjM+uQPoG9PHpjNtLZp9btXc6Gzr2MFdbajPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kNxQQu4d;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A6E606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kNxQQu4d
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980Ass3192444;
	Wed, 9 Dec 2026 08:53:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=c/SiPDwjXSdj2RFka5bS4JM/8bk2
	mCq0lXnKiOjSVm8=; b=kNxQQu4dsawbSE3DlyNzlEivwm2ygzjwT4q6a1u/oOKP
	0iU2ji3plwd6/bkkWO9rjZmpJmEXsK4Hp3WFOexhlI909JVAOA0QSkC/g+lNDaxj
	76j1baZxa8FZkpqUQA9nMLaQ0Oh7pRQolvijo5bOU4dgmMUGIWfFjSjZUuzgW2Sy
	w0vJRUhO7r2hfFYKQfzxX2DiK4nBlisOfyThdJQ3huRE0EyjyJEt5Z7U0Jx30llj
	HYfImlkYcCW7EPS07KcO56cg7GuITmJ03Qt1qK6lqHHxVIuyAwdtFH7Er+9dox5/
	RoySonMnsfPUjY84WRtKXeKBxdfPRk0IJAAm2rSk9g==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab42pvs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:53:16 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YgGY1084958;
	Wed, 9 Dec 2026 08:53:15 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjm5t3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:53:15 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B98rDjR31720150
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:53:14 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A0D6458061;
	Wed,  9 Dec 2026 08:53:13 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7559658058;
	Wed,  9 Dec 2026 08:53:10 +0000 (GMT)
Received: from shivang.upadyay (unknown [9.123.11.24])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 08:53:10 +0000 (GMT)
Message-ID: <6dadf5573f837c6c8fd5d90d65c0dc68c5989a0d.camel@linux.ibm.com>
Subject: [BUG] i40e: i40e_remove() hangs forever after EEH permanent failure
From: Shivang Upadhyay <shivangu@linux.ibm.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
        Przemek Kitszel
	 <przemyslaw.kitszel@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        "Oliver O'Halloran"
	 <oohall@gmail.com>,
        Narayana Murty N <nnmlinux@linux.ibm.com>,
        Tasmiya
	 <tasmiya@linux.ibm.com>
Date: Wed, 09 Dec 2026 14:23:09 +0530
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX2YEuEfT41NKT
 BEbrfipgEESqSPEQXcj2tNY64rELIhVvTexPfkX+2JTXUJwi1xzv7wE3/EBNOYLJx+WpgMn8n9c
 QlMzpF6kt0vBDHMIjwd2nRpQizzdwuOGhPIwKB9lrsszc7sBnbmRLFJp76ldcwnhAed9uCXJOkZ
 s9QupA2rkzHzELHOX+cdTMwdF8f8SyKtKQbwMF3CwcJZHC4Akdk9c+YDa+gZKnT/R/sTgt+NU4/
 Iz/4GiUwC0m//KNobPCMRcC6Yu27yGNT1Y0VJC9H5/o78B9RzM44IFzAb7YWx9SRkjeZoulde3T
 lenthOuXOfRXGcSqkftyDb84j2QPwqN5+3mWX/qevGfFXmPt5b/iZuduIeesR0wp0kAWAoDwMVf
 zOwX91fiEh/9UUqvMoid3oMvSBx4Yv1Bd9w5c8ROgI9CjxuWGhm04ueyG221TbzV57cMsBcpa5y
 34jo3mq42qOHbIDrb8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX9Z7lX+7eDOBq
 CnkTRoWd5zGWANPzkz0+nMpJok4rR/W5pnSz5ThLfsxTCUnLmpnxmsWLKhIoE+kffFbmrm+onWt
 WvK1Ev7ts8NvcI+2DvQaaOK2RQ8+e9A=
X-Proofpoint-GUID: UB2YC9iMWG3hbdTgiAgdHZME5eIRbX6U
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1916fc cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=lfrbxbBNlMuemeIUDmMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: YE2LiF8PBSzsN9LgAJfsx2vGdDH-txyM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030

Reported-by: Tasmiya <tasmiya@linux.ibm.com>

On powerpc (pseries), when an i40e adapter exceeds
eeh_max_freezes, EEH never finishes removing the device. eehd hangs in
i40e_remove() while holding pci_rescan_remove_lock.

Kernel: 7.4.0-rc5+  Arch: ppc64le   Driver: i40e

Reproduce:
  for i in $(seq 6); do
      # 0041:01:00.0 being the bdf of card
      echo 0041:01:00.0 > /sys/kernel/debug/powerpc/eeh_dev_break
      sleep 5
  done

Events 1-5 recover normally. On event 6 EEH logs
"permanently disabled" and tries to remove the device. eehd then
sleeps forever:

  # cat /proc/114/stack
  i40e_remove+0xc8/0x790 [i40e]
  pci_device_remove+0x6c/0x100
  device_release_driver_internal+0x290/0x330
  pci_stop_and_remove_bus_device+0x88/0xa0
  pci_hp_remove_devices+0xa4/0x170
  eeh_handle_normal_event
  kthread+0x194/0x1b0

bpftrace shows pci_hp_remove_devices() entered and never returning,
and pci_unlock_rescan_remove() never reached.

Cause:
Each normal EEH recovery calls the driver twice:

  ->error_detected(frozen)   i40e_io_suspend() sets
                             __I40E_RESET_RECOVERY_PENDING
  ... slot reset ...
  ->resume()                 i40e_io_resume() rebuilds and clears
                             __I40E_RESET_RECOVERY_PENDING

So after each successful recovery the bit is clear again. That is why
events 1-5 are fine.

The eeh_max_freezes check runs before the "frozen" callback
(eeh_handle_normal_event(), freeze_count > eeh_max_freezes). On the 6th
error EEH skips the normal sequence and goes straight to
->error_detected(pci_channel_io_perm_failure), then removes the device.
There is no slot reset and no ->resume().

i40e_pci_error_detected() ignores its "error" argument. It treats the
permanent-failure call like a normal "frozen" one. Because the previous
recovery finished cleanly (__I40E_SUSPENDED is clear), it runs
i40e_io_suspend() -> i40e_prep_for_reset() and sets
__I40E_RESET_RECOVERY_PENDING. Nothing ever clears it, because the
->resume() that would do so is never called.

i40e_remove() then waits for that bit:

  while (test_and_set_bit(__I40E_RESET_RECOVERY_PENDING, pf->state))
          usleep_range(1000, 2000);

and spins forever. eehd holds pci_rescan_remove_lock throughout, so
all PCI rescan/remove is blocked.

Suggested Fix:=20
Return early for permanent failure in i40e_pci_error_detected():

  +	if (error =3D=3D pci_channel_io_perm_failure)
  +		return PCI_ERS_RESULT_DISCONNECT;

Result with this change:
The device is removed correctly and no task stays stuck. However,
removal takes about 40 seconds. During that time the console is
flooded with errors from i40e_remove() accessing the failed device, for
each of the four functions, e.g.:

  i40e 0041:01:00.0: ARQ: Unknown event 0x0000 ignored
  i40e 0041:01:00.3: VSI seid 403 Tx ring 383 disable timeout
  i40e 0041:01:00.3: Error LIBIE_AQ_RC_OK, forcing overflow promiscuous
on PF
  i40e 0041:01:00.3: ignoring delete macvlan error on PF, err -EIO,
aq_err LIBIE_AQ_RC_OK
  i40e 0041:01:00.3: set unicast promisc failed, err -EIO, aq_err
LIBIE_AQ_RC_OK
  i40e 0041:01:00.3: set multicast promisc failed, err -EIO, aq_err
LIBIE_AQ_RC_OK
  i40e 0041:01:00.3: Setting promiscuous on failed on PF, err -EIO
aq_err LIBIE_AQ_RC_OK

I can send this as a patch if acceptable.

Regards.
~Shivang
