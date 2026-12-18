Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604841;
	b=AOtDXd0OeZbYsz1cvXkEqtYrK7Ug5DD15ZnGhv8S4WuW40xCP5I88spBKJf9r1+kXsh7
	 sZKAe2jEHo6+vq0Bvvg8XU4MSaNaur/b8JQAznmf6OA8Cxsw4Zps5p+nfoVaiQqEXSE8R
	 RdCBqib7Nr3WWORzglsitTnfARzHiO4hFulHUeri2QfgjNkQZ+cZmkV9NU6+c0zowgBuQ
	 yV4miYE0kzeEj3qdln+hiDm1PhjqKts8T3/W+tveQH9TqjGF2CXwO20tMsCto0kPvf8in
	 SmiZGtSwebC20WUOK8k4smhFrtZ61Gp/VPu7q+a/cHQplIm7Ndww3lKy214leLtaeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
	b=Lo7d6SdMaXtkLE2+mJoGRAOtQSjGB70H0xdd9WoitxVBCDB99N05UJJ02UsEUI5AKDQP
	 qFp8IZeKEY/jTyLjfX+F7dV2h8npeQelDfOTuOIozL0ETm3kVwvcDJkXVdlTPJvUfxsYr
	 WvRBQA9mdAS4vn0uMKYFAm+QnuCvCljJ5/9rQEnBLiC3GGKq50AI4l+leHszT2toIJONz
	 pglNPq/SFGCW89kiLT4Jjv2sBkXgI3FvBzbuR4w1roQ5t3vfwl7Oo5WFm4kCt50qfyRj8
	 Xxg9ZeP45CLIYo3Qcez8FLTz9Fbo2kRzzfBQVkkUyymNOYvL0sl6x4seOxS4uRVDoag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0trOe30T;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8CC606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8CC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0trOe30T
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1928815a91.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604841; x=1798209641; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
        b=0trOe30TAlqgEq7Df4J3WQiW5enrwOa6qbJ4ysU++udR2XZsPKCiFG0P3NQU8N+2GX
         H95SlBy/vKEwKVBSLNrWUJLsgu1hgxNKYAa6tuu1F8qFvbHL+tLlsKU2jjRHd7Z6nuz+
         YMpPx14EzlHrT0wj2ftjrkVLtjC8g+PyK13e73lqQym4wuTo3ixCfWjA4DSthUEVTXNM
         LlktO3g2u7GK9XO5QO6c7OslB4/Dl3IhPTbSNjQM8JuEx4GwYHi9N/kbCxP3Gd7f+3mz
         htUTodP8OJ0i1wGcerJ9vPfz6ocZsIm8K7SPiO4qOMhsjmGH/z26vHh/HToPRAXNzTU4
         T0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604841; x=1798209641;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfVT/tA/Qgcycj0OjCd12xuw/rGk8R0ak/MLkDwJ8os=;
        b=YbUVC1gHMFOiKXqlvd/KlCg809lGYoEIseLvQtMVNvB5IdWDzb8WeV307XSi49LjRu
         Nlc5N7QxjyJv6loH6Bo43XDs7KSp5IH9FTi9hbZY4SJCyqeZwwftsJhXzl4lRWNyacSM
         bfjoUKIqUTdAFRghkwOUwu7jFN/OoiNMPUID+9AFLdvUZM+lWc0W3NCW7eGb29SWnH9Y
         2Ch0yr+DIBFKLy4c+F5z/bAzgA/5Cenh74VqZfsKetEaKA1Lxzo5qBpgBhEdd6kc02Oa
         3gbfww63/75o61LQlo+meluz/Q+aPhapqRmbY4neQeKDsocL1z8t5oj5/TGtZ8HxeO6U
         WGfQ==
X-Forwarded-Encrypted: i=1; AL+hErGGxD2JuWXCZLH3yauPkBwG1nLb5Y9k8nmBgNZ8ISFMez1E5Obf120WhJEhN/4AeCTggQ47QZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uELvdvBvZ/dlMnJ1soOrroehe9mUXxYCvOCTsbRjKmoQ65Occ/T
	cAbHppGuRvLpxn6uJvMFlB0WzsrJLqNdFMX1eqDIM8hR30w0kiijnfoZ
X-Gm-Gg: AZFdTZenwpa21wRqplMcFi/T5HinGxOqpCeD9IwFZ4WLTY0vuIBGGGOrpJbx5IkG9xh
	X+KsEVwPU8pE/KdKrhkRgGqZmpW+X1Kb2sVp1HnAM3QiwV8G0CPJlqN6W5JmBcM9B4YR7ffoXoD
	zfxa3ssX+dRGS2nTlwlEGF+CPqxKCFibcxNM/uZSVj/o9mO5YB7w9fEVq9iwZSfGX1c1lK8J0nZ
	Axb3ZDn2mdBWCBGoxZCQ2uRudCiUb1MMjWINChpBsqpog5KoGgoh6Iggo3EzAIqJL3soIF9aCkU
	J9xJnNEX4bKz45nGm1OmEEV9l7AYCTnGutnB0HKJGIROLqSabQhY8+Fmm9R1aWwNEku35PYYmC+
	Hxcum2jix1B5I8i5mmR7XQCV68Z5mgNRz3P57ism6Fhrhmdb/L17O2hSjKXvwVDWYolQ9ztOzFI
	ub6GsPRiySWEXUd7kpivEI3bk9TU0+6WwBL9D33QVHpdSbPdYzIwYm6nJxlw+V0QdxeHnu+g3fA
	5ARSKPg1MGbPvPinKRNxulujd7PspGkfTbvUlRBakp+SOvfpozUMwqiZI9KxeSGTFtHEtvw4wcN
	3+evP9lhBGz0gCyQ4DTZYEog3i1Ut5wMg76D+czyko3oxPjPCfaAQ7PoSxQ2n49qN7UM+b2s2eY
	LXj2Kbw/eigM8dDXuROgR68yQkKzy2TkjTUePNnGdgRr8
X-Received: by 2002:a17:90b:3c0d:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b96ffb838emr4892548a91.48.1797604840741;
        Fri, 18 Dec 2026 06:40:40 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm11414458b3a.28.2026.12.18.06.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:40:40 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>,
 Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338C478CB31467ECF2BA42D885C2=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
 <20261215050030.1809001-3-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38C478CB31467ECF2BA42D885C2=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
Date: Fri, 18 Dec 2026 22:40:35 +0800
Message-ID: <179760483511.3690002.1318216410657160393@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Wei,

Thanks for the review.

> Only need to check FEC_T_TMODE_MASK to ensure the Timer channel is
> disabled. Writing to the FEC_T_TIE bit should take effect immediately.
> For this reg, only TMODE needs a few cycles to be updated.

Understood. I will poll only FEC_T_TMODE_MASK and correct the commit
message. I will follow your Dec 14 explanation of the register
synchronization and keep the existing polling convention, without
adding speculative timeout recovery. The tmreg_lock scheme will also
remain unchanged, following your reply on the lock-contention question.

> Is this correct? Should it be "fep-> pps_enable "?

The !perout_enable check is intentional. If a PEROUT enable call drops
tmreg_lock before calling fec_ptp_pps_perout(), a concurrent disable can
clear perout_enable without enabling PPS. At that point both flags are
zero. Checking pps_enable alone would let the late PEROUT call program
the channel again; checking !perout_enable rejects it.

This helper services PTP_CLK_REQ_PEROUT despite its name. I will add a
short comment explaining the cancellation check.

> fec_ptp_init() is only called in fec_probe(), at this point, there are
> no concurrency issues. Using spin_lock is pointless here.
>
> In addition, I do not understand why introduce a new flag ptp_present
> here. It seems to be unnecessary.

I will remove the lock around the initial true assignment, which is
before PHC publication. I plan to keep the registration-error reset
synchronized: cdev_device_add(), called by posix_clock_register(),
explicitly permits cdev callbacks even if registration fails, so
"registration returned an error" alone does not prove no concurrency.

The state flag serves two purposes in this design:
- Probe unwind can call fec_ptp_clock_off() after clk_ipg is disabled,
  including before PTP initialization and after fec_ptp_stop(). It
  must skip channel MMIO and must not cancel an uninitialized timer.
- On removal, fec_ptp_stop() precedes unregister_netdev(). Marking PTP
  inactive under tmreg_lock prevents late PEROUT enables and PPS
  re-enablement from fec_ptp_restore_state().

It is local channel/cleanup state, not a reference to the ptp_clock
object. I will clarify that distinction in the comment and commit
message, and retain the existing ptp_clock pointer handling.

> to here, I think this code block could be removed.

Agreed that there should not be two cleanup stages. Rather than keep
both sides of ptp_clock_unregister(), I propose blocking new enables
under tmreg_lock first, then disarming and draining before unregister:

        cancel_delayed_work_sync(&fep->time_keep);

        spin_lock_irqsave(&fep->tmreg_lock, flags);
        fep->ptp_present = false;
        fep->perout_enable = false;
        fep->pps_enable = 0;
        fep->ptp_saved_state.pps_enable = 0;
        if (fep->ptp_clk_on)
                fec_ptp_disarm_tcsr(fep, fep->pps_channel);
        spin_unlock_irqrestore(&fep->tmreg_lock, flags);

        hrtimer_cancel(&fep->perout_timer);
        if (fep->ptp_clock)
                ptp_clock_unregister(fep->ptp_clock);

The PEROUT enable path checks ptp_present and starts perout_timer under
the same lock. Thus an enable either precedes this state transition
and is drained, or observes inactive state and cannot start the timer.
A late direct PEROUT call observes perout_enable == false, and the PPS
restore path is rejected by the enable-time ptp_present check.

This removes the duplicate pre-unregister disable calls and the
post-unregister cleanup block. It also handles active PEROUT, which
ptp_disable_all_events() does not disable for FEC.

This is limited to channel state and PEROUT timer cleanup; the existing
PHC/IRQ object-lifetime synchronization issues noted in v4 remain a
separate topic. I am not claiming that this change resolves them.

I will also add the earlier spinlock conversion/revert history to the
patch 1/3 commit message, as requested in the netdev review.

Please let me know if this cleanup arrangement looks reasonable for v5.

pw-bot: cr

Thanks,
Yaohan

