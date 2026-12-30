Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618597;
	b=wFQc41dSgpZmOzwk4bXJE5ODBmMELDQIoDY8HTHOUGD/u8ky7qaY2ATtFPAnQV4I7iIW
	 BipsaPzLl9xBKSZJX9emxCtgjkcMamtrRV4kLHSsYb1QGPyZOkEpOzXdBSviycs1yN5Mm
	 O/5pXrFdZS8OSekGvozmgpgOO9DIleH5x8ia6t9J7s6YzJ95aV3lspcFVP98hbA5Y06mN
	 +ngfGVSCV/RUQmhWKVjBeA2PI7FttT9ddhgAPGmkNamp00HJKF3cyWfW5rZzB8f7gkFJb
	 IkEPGCnx3H82QxjBpS0pQyMgGzi2Zab/LFH5eZ6DfM/2StObtxIzbwPmI8e1pIsSkfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=EVGhVCBJ11kKWgjNejtKPVrbZwBeH6kNMf7v4e0ZqFw=;
	b=TyHod2TQDcryrME9M2BRPwNdnM36RMW2dsu/MEM57K6DzGVGoCmOyfA+sJDGziBOYaKR
	 2BVuV3qjbEWFPwAaB4xdTgApDFZBRYSU120ClUo+REMyoyHarH/GN2hsYK6XAk5qGV/TN
	 bzG5981oD3UwRwMVGQfAylwmfRXAvwNB2QxQo5AE9+vpMkW+COcvJ3axxatBlBdGjvqVk
	 R5Qxnwr/FJR5n5tO0H2OOzgxFDSjlQ7H9JLAY9qwoZXslXRn5VphtPycD6jJSNU37CTYS
	 lfieAYaByKgOp5bOq35sf6KyoSCOdfdyeg7F+EWq2Y+RGHJaGYgRI23hAnM7c6GQVRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyes.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y4a+03DV;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797DC606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyes.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y4a+03DV
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso2602123a91.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798618597; x=1799223397; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EVGhVCBJ11kKWgjNejtKPVrbZwBeH6kNMf7v4e0ZqFw=;
        b=Y4a+03DVAlZmJbQ+KrQR7JwULYeSzd1YZWfD+Fb549mqZvoz4KRsaXDy1FdqDwdH94
         rDorP5kCtK4VzrXsB7uhdXzLMnb94eSlOQwgHgTfDLxDFHrofO3wNhAVNnFIfBXwq/0j
         1G+gsxii5uZ1Z8wJjhfQ38QwEkl2FPB9B4XHa24jSmYMzBExinz1oRQAqh015ulbwO3v
         9M8bClnMuk3NCNgiYROLRH/d56Go3hcVri4DgB9u/IxREU3jHn2N7ExspcUzd+VymV/k
         VUx98if5ZOtkSTFhQiXPcrNMYj8PM8dQNHASj0MEF95m8StC98kfnxYTMJNCvnFiJQxO
         0N7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618597; x=1799223397;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EVGhVCBJ11kKWgjNejtKPVrbZwBeH6kNMf7v4e0ZqFw=;
        b=Gh6VpYly8OVfWuFW5Tv23DBvp23G1SHImm8YdsU/O/QRRENQ63pjvyKh3I/JBCi8+f
         KssHPaNEjJ1ejtFocfYvsxzHz5c7FL7zZwe9CsaimFN0vvz29v2YntsuGca+0T19Ld4m
         sMNOCFIbQBBniW5UuO0a1tfTqJRmae+0QNmYEK14vX/RhdGDQCcu38mRds6+isjhZjwr
         bU1xx7XTpRkuTVJN56N3DvOFxq8wK8lkAZYOe6xEnnPAPZ+GZq+CINcGMrVgkIhNBplZ
         AS9VQ/+keNfjfi8HHPgVHNA7js4LwfbN7s94lXumuxanz3YuT1sj5tc9cHIG8Bed6+jn
         GLHg==
X-Gm-Message-State: AB4q+uG7olA4by/yOXb4dpBrOS7nuyRkokGyZm/JGLl5JxLfwqdMwG8w
	8KeeFHr9BYR8agE7BllADCJxoMz1aHO9jl1wg56NqqNBBgdvf5LO7E/yoO9rdjQp4XSacSBVJw=
	=
X-Received: from pjbch18.prod.google.com ([2002:a17:90a:f412:b0:3b4:33e:4471])
 (user=wyes job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1a8e:b0:3bb:96e5:4cc4
 with SMTP id 98e67ed59e1d1-3bbbb4a0461mr21328816a91.22.1798618596379; Wed, 30
 Dec 2026 00:16:36 -0800 (PST)
Date: Wed, 30 Dec 2026 13:46:11 +0530
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230081613.661621-1-wyes@google.com>
Subject: [PATCH net 0/2] idpf: fix RDMA auxiliary device teardown ordering and races
From: Wyes Karny <wyes@google.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	intel-wired-lan@lists.osuosl.org, jacob.e.keller@intel.com, 
	tatyana.e.nikolova@intel.com, jmoroni@google.com
Cc: netdev@vger.kernel.org, emil.s.tantilov@intel.com, 
	aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, joshua.a.hay@intel.com, 
	madhu.chittim@intel.com, brianvv@google.com, praan@google.com, 
	Wyes Karny <wyes@google.com>
Content-Type: text/plain; charset="UTF-8"

Two fixes for the interaction between idpf and the RDMA (irdma) auxiliary
devices.

Patch 1 serializes plugging and unplugging the RDMA vport auxiliary
device with MTU change events. Unbinding the RDMA core driver and then
changing the MTU dereferenced a NULL adev, and a concurrent unbind could
lead to a use-after-free. It adds adapter->vdev_lock, similar to
adev_mutex in ice, and resends the MTU event once the device is
published, so a change made during the RDMA driver's probe is not lost.

Patch 2 removes the RDMA core auxiliary device before the vports are
torn down. Otherwise the RDMA driver releases the PF's HMC function
after the primary vport is gone, the control plane rejects it, and irdma
fails to probe on the PF after every other kexec.

Both were tested on an Intel IPU (8086:1452) with a v6.18-based kernel;
see the individual changelogs.

AI assistance: the races fixed in patch 1 beyond the sequential case
were reported by the Sashiko AI review tool.

Wyes Karny (2):
  idpf: serialize RDMA vport aux device unplug with MTU events
  idpf: remove the RDMA core aux device before tearing down vports

 drivers/net/ethernet/intel/idpf/idpf.h        |  8 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c    | 92 +++++++++++++------
 drivers/net/ethernet/intel/idpf/idpf_lib.c    |  6 +-
 drivers/net/ethernet/intel/idpf/idpf_main.c   |  2 +
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |  9 +-
 5 files changed, 85 insertions(+), 32 deletions(-)


base-commit: a786e9f71866ac875e994e166e555e1da57042c4
-- 
2.98.0.rc2.307.g244b56dba8-goog

