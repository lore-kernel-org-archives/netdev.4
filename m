Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012566;
	b=lCAVXcmIVu4npXis6X0x+tR9OGpvfLgWL/1KnYzlNKy6hojYmZU/HQvo9XCiNsXVflnu
	 ot05SCJnr3AFEbM3YpYeFARTar/w/LVWSzkg5WVaefKMV8a9rOV1rUhism6l5GtMLVSiO
	 Kk8RaTD/NdQJOyJi9ciZGIsd5kxSG3hky7Q5lm7Io0RcXtIUhBvIiwdO2RLrTtcHM1lBt
	 S/fgF/7/RtsJU+/lHMfIIkira8BNO0QGt2sJsdsfrC8V19VMFkFm29qca0t5P0xi8u+sx
	 eeahRyC1dElsyOOdqsBJuTp3R4SNVIlsHrbQqOT99Hy1oPNkBnulTTzv/7bm/4oCmXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
	b=H0Nqxe1QWzg0h3WUn0yq09cNN9c+LsEEdQcmwUg3Of0bsp+WQ22ch0x63q2cXeRMzDbt
	 kHupyRWtDAcVM1UgNFV9gVU/8zLzWgiHf34Uyk0prBUkd2DET70BCsIBW6Zfp3q7rncIF
	 qabbPPcmMRO06/tNN1qyb+Biltv0zZir5ckM9SvCzEqHka8WT4pj31wdb13KDP1KQyfGX
	 /1ZI+OOHzpDWgV9ftrthbNqu1/liTprRzvSU25rRt71ZVoXxvPIcuu5RNGD3pzMd15JLC
	 J2HhDnBxhuFbkYXliuVtDQDHs2SXTX7ehaan3twq4u2qbDIDLi5NAJwmXB2+SUoOE3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UlrUaP/M";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED194606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED194606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlrUaP/M
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso498050eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012565; x=1798617365; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
        b=UlrUaP/MtVHN8R1fnYvyQZORdVMhcX2cgDXi+bbDfysSZwd3oSP950IqtBALkWXSe5
         2CT22HXwEUOVdgBsr0iIK3+qmvCXhpOfm5H+Uy2i0VHECGaGgXGTWVvo3K2tZPZIHEEE
         Wn2RQ1b6FYCocWzIlUI6Y0xg03FVFzyjrrX2cS8SyKaIL3u46yvctAbUvrIU/AVi7xUp
         ssmGb//ML17ZfgNaeDOsK4rrhBXAM0RXs+kw0lVPw21btDuoUkIddnHTxoFqSP6r9FCU
         A1OWOConcsQ3w35dhfuDftdFNR2ykPbo6+quwu3yjYS3KKch7MUw5RisDXwntbTPjZVj
         CuEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012565; x=1798617365;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
        b=umB6eNnqj9SufaZ5umEKWiUcds48CF+nmAP50LaI+i11ml7ZQxICV4E6hPlL90L5W/
         hy6u3ZsrMAxzDvWJx8Re4kUEM7yCPooPSkJcv8QSpRBS/nkuu4Bx9HvZN3qqxnaezR0R
         evstYohLw7tIPA+F+N6v6qF6nZ/2LWD8RTFXhLZDYgM1blJyG1k7z3+9UUTas7u2vdJA
         k7HzgjyIGBi2hbkF16VD1zVfsieDIyAPqfvl/6EZYatkEJEe19HXqXXogQ7iVp6IAx/+
         7fMevfBDz9x61bdQS3SsLWRtRzrv4JLqGMEqKP8zWjD3BqziqqF59XQKnnjqpyw/PUJk
         gUXQ==
X-Forwarded-Encrypted: i=1; AL+hErF0iTTJnV8lnwozMYJ+s1t82PqyToovtU4g7kB3QCWarvLmg7W7vVfCEzLZlst1xDBpyslBxFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHf9MK0J45yvVNyOIwSzUDxra0uA7W7Ma8VJ7udmBaSrCy2rHH
	7JWw8F95yxuSNB4cv5mMbjfrmxiODnGKrlOsEeFFzD6QMuEvlz5pVx/M
X-Gm-Gg: AZFdTZdVpim/sQwE7k97DvBILuaLxEMJW7bLcUErMewHSUSNaffk2kaY/Dhfz3Z9jcU
	YSO1sHUqPNCTqiZNr/NBGtR0OQvHNEPcJeCq48Ng3RxBonP4V6iUQh4XFUCBS7zCdJqZqSHHDyx
	QSSW2JctrD3kNb0EKkXTzgQgKWPG1Dp1enFAHfFyXi7NIApSXG3+2sN+JaNRm6AKJ8A3+/rj09E
	vimnAyRsryzsRJ2OGn4fD3sCub/H6cn4kKZ37ClLqGX+NGY6lN+7kX0/6rWUc3gSzcnAkE1ekPd
	YYo8WoULOg5kHwR1R3OdZryJgRtq9tjkoafaIYs/o7giYJ+01q8y3lLCKOgZbcTEsfxPqks2F9u
	9REDC3ooqzWd3lYwDA3lYRYCBgRq0U23L4QdsiX1q+4x4x9PNUDqrr1Qh4DtPiUn3jvLNY3oBFv
	kGBrGXqRq4Eesmb8m5J81mMawFfAV/G2FNQaRTnsq8bxLuZaDCW395ra1teQmzStZK0KAulVE9K
	XvlC4SpEMLr7Ds1hAABjr3r0KF6EFosaaesUOl9ZkaWXES7Mc7UKgc9P2HuBKk6H/rou77FYDpo
	RJpDRIvXtAUW00rm0e3uP+yk+1cRQros4xF2E+ZmHc+qnzefyTSe9ixTpva+Dw==
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id 5a478bee46e88-38b278d04fbmr6334244eec.22.1798012564968;
        Tue, 22 Dec 2026 23:56:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm40203412c88.5.2026.12.22.23.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:56:04 -0800 (PST)
Subject: [PATCH iwl-net] ice: dpll: keep a valid lock status if the initial
 CGU read fails
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:55:48 +0000
Message-ID: <179801254853.3139202.17831772822205131968@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

ice_dpll_init_dpll() reads the initial lock status of the DPLL from
firmware with ice_dpll_update_state() before registering the dpll
device, so that the creation notification carries a valid value. The
return value is ignored. If the admin queue read fails,
ice_get_cgu_state() returns without writing the status, d->dpll_state
stays 0, which is not a value of enum dpll_lock_status, and the dpll
core reports it in the notification and in lock_status_get() until the
periodic worker succeeds in updating it.

Set the status to DPLL_LOCK_STATUS_UNLOCKED before the read, so that a
failed read leaves a valid value that the worker later replaces. The
failure is already logged by ice_dpll_update_state() and registration
is not made to fail, since the error can be transient (for example
during reset recovery).

Fixes: 7a1aba89ac54 ("ice: dpll: fix initial lock status of dpll")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ice_dpll_init_dpll() ice_dpll.c:4577-4578: ice_dpll_update_state(pf, d, true) result ignored; on AQ failure ice_get_cgu_state() (ice_ptp_hw.c:6117) returns before writing *dpll_state, so d->dpll_state stays 0 (enum dpll_lock_status starts at 1, include/uapi/linux/dpll.h:42). dpll_device_register() then notifies and ice_dpll_lock_status_get() (860-873) returns 0 until the periodic worker refreshes it. Needs a failing CGU admin queue command at probe (rare).
    
    Similar fixes:
    7a1aba89ac54: the same problem (state 0 reported at registration), fixed for the success path only.
    
    Not done: no reproducer; not run on hardware or with the affected device.
    
    Threat model: regular bug (a wrong status value reported for a short time after a rare firmware error).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/intel/ice/ice_dpll.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ice/ice_dpll.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethernet/intel/ice/ice_dpll.c
index 5148e419f49a..58f38f5f9ff4 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -4573,8 +4573,11 @@ ice_dpll_init_dpll(struct ice_pf *pf, struct ice_dpll *d, bool cgu,
 
 		if (type == DPLL_TYPE_PPS && ice_dpll_is_pps_phase_monitor(pf))
 			ops =  &ice_dpll_pom_ops;
-		if (cgu)
+		if (cgu) {
+			/* keep a valid status if the first read from FW fails */
+			d->dpll_state = DPLL_LOCK_STATUS_UNLOCKED;
 			ice_dpll_update_state(pf, d, true);
+		}
 		ret = dpll_device_register(d->dpll, type, ops, d);
 		if (ret) {
 			dpll_device_put(d->dpll, &d->tracker);
-- 
2.43.0

