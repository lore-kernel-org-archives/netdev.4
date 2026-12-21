Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823175;
	b=NQd6y4nOKaHLPAEA5omCWnF+/k5w2FoB6lD97LvmeXi5+s0tRBgeW+MkRYb1YeJAHldZ
	 vt5mrctid0AfGA5ItVBF43WEEWy8sEc9xFIUPVfYaoW7T6wcRGT0Eq8BzaxdxnYKwGt9x
	 1lwQ4pHLJgex5RtIxS/XwZBpqmG0a8ZMNQQLCts96F1mMuw66seWiNOBTdcGSWQnhJnoV
	 eZz9U3ELfOli5XbA6hDam1Fh7YnelsE6itX5J7XKAuJ9/rjWvhhuS8d8OBfaEAXbPOgLu
	 YYFV8LMOgADuy9nQGjKLtC/SpjLEEGEhv3kjKo1aSiMCbZBKLcriZLdRCd8l3NunIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RIEHznHMrYckrr+xgvF3QFCI7qJnO4I1ea6hKuf276s=;
	b=nglgm3TAukPdS1C1nxtEXc+/JOmjOOardhM0n7eXNgn6MMeRohvGKV8ucnqDAWJ7NSUc
	 3AqfzxSRmV9fxc+gq2/xSCZPFY1G5LcmhBJcMMcAqLLHcnSMQuBZuOv1LqoG4Bhf9ch13
	 S1p3ZsxQJpkibwJeXE/AOGYDi/TwP6i5GxJ/+6y63niZ/dKR1qZluVnBXTed7SZRapNrm
	 ecBl3kRX8apyQimANf1a92WUbL4Blib5/yeWOnfcJIuLpf5oUQb7xLX51dLypD9NSdamt
	 23rH6qxRVcf0XCbS06mE63an2UT6ya4pKUKscikxZ1aTkRsqx6ugz7+s648tooQ/HhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ksh9Zi4p;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A000A606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A000A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ksh9Zi4p
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso2737337a12.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823174; x=1798427974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIEHznHMrYckrr+xgvF3QFCI7qJnO4I1ea6hKuf276s=;
        b=Ksh9Zi4p5vztfCH5Evhf+4PqeQq2WZc557UNVFO8w6ayqDoiiqxNvQTPrvhf3Yd3Yh
         JZglPFZRSEJffau7g07EtWMCA9sjO6Ub1G0opYNQENuL6g2d8LVOGhmmNdG4gJRMYE1e
         idMpN9drRCXPj2rPibWccKIoUs/yAqMHTmu8/wILESfLYe0wMUbvXJ+VGyrVcHEIitVa
         sMHh9pEIirZvTAvWXnH48YnAOaFb51LXB+L4lDVKHE0U2bEO9oRHsT9stDAa6oC1WQOc
         xLmlpit+iPKf3FNLK2ZA784JN5JsYpbRlZocx9Bp7fPm6K7WNj18oC1bFAEVZl+9ajFf
         wWgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823174; x=1798427974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIEHznHMrYckrr+xgvF3QFCI7qJnO4I1ea6hKuf276s=;
        b=g5gwHfEUqfPT/aeH+u/DefCJSonVBLrE0lYkP6kXcD46BK/aE6QEfHfb36MrQSqJsu
         qClLURAWLzNfrOUMkuROkUd+fj0ZNSn4ldxlOEiLGA/GXFIvbiZcB+VtDu1c9OMWBoWh
         C0A/z3Cdapj4KtHn2w1oPsbTsVMCm/O7Yiizkd+Ko4lnUKZEvIOREYqLk4gWlrriIqWb
         +TpAbSV315E/sWn01QV1iLT6INh9Sup2Cwl0l2/ByJxNVqWJZ3YjS02aEBZxTfdfuKb6
         6c8tFmFangh+qFDFD05a1+2A0khFaGqXmhI2vpbUfX47tykt1FhhbXFqWjgtiZH0f8ud
         7lSw==
X-Gm-Message-State: AB4q+uGEvvIbvHRnO4sF2w07MCpCXPJsMqQTbDtJ6r9kA7RLR4KfSjSG
	u6Tmst6awBxXP2/xUWsmkmIzFrenGpy+usaAb4CRfvBsZXre3gutqQOr
X-Gm-Gg: AZFdTZdpbZJuVgSS7ts6Z5yXREBxScnnCIZxiX8IPDgnbViCvzbnGSPc5tiRIaGHeIg
	EU6saRfhjpAq+UMe/XN+H7vQPwSsZUx+YF7Da2TkJDCQIFrhTzYMcOsVbStFI+hMMDKKUKI/1ID
	m+tMXC2sDvzpJkNn2lzZgnjbrHQ4lgI1L8BTGEzJUy1E+FPePiEW7occ61+40sjRZ3v9P41qXgw
	FHstnUMU0k847/kltZ5oFGLbl6atr8HBeZg1v9phXUAhkUpISDsBX3RXYwNpU2sXy1h8jcCTGnc
	U/bzJGh8xZicY2kYFJKSC6dXUNv2aMkxFKdEH8MwBKZu4NMK7M/iED3fhOKMDXLmYZ9N+iyzLTb
	YXETcvTW6aI3C0LqjCY5CHJei3ssV75p3WoHEEDxYDM6nv8ZFEjFfs2mCnm4RgWc8FD+4ALMrG2
	/Ba9fRbEpdwUaB58Wvp0Qk9DGL3F40rXF/r87DbS0wx9ff27zFcgaF0V4hpjdJHR8WTFtGofsR3
	915WKdv+/0+8GIpZHdH5gt43auLML9csm7jSXdZMNNN3z+tG3jd/l7EcNsfqtBDtJYCBNisYrL2
	3T/rxxl/WMwacMy/LNT5sOMSJS2Yax2cbgVGGd9zrwaQ6TBkuYnaCRzSmmyz7YtHxUIlyaILkfS
	Jm8Hy5HtnpFAbuZNK1cmTfgIyyswb7pjOVlsSE+HP/uuSZzhtjmY48Lp6ig==
X-Received: by 2002:a17:90b:2704:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b9b6925baamr4451755a91.49.1797823173842;
        Sun, 20 Dec 2026 19:19:33 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm10076011a91.2.2026.12.20.19.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:19:33 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	sam@mendozajonas.com,
	fercerpav@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gwshan@linux.vnet.ibm.com,
	joel@jms.id.au,
	lvsr1@lenovo.com,
	xuyq21@lenovo.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net v3] net/ncsi: keep the request alive through transmit
Date: Mon, 21 Dec 2026 11:19:27 +0800
Message-ID: <20261221031927.1055563-1-xuyuqiabc@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179753554286.3147.2293022525564440763@kernel.org>
References: <20261216072303.2220069-1-xuyuqiabc@gmail.com> <179753554286.3147.2293022525564440763@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 07:25:42PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this report success for a command that was never sent?

Yes. In v3, ncsi_xmit_cmd() returned 0 if timer_delete() failed after
a transmit error. The caller would miss the error and the state machine
could act on a stale response -- in the worst case applying a MAC
address after a failed OEM GMA request as if it had succeeded.

v4 supersedes v3:

https://lore.kernel.org/r/20261221031700.1017931-1-xuyuqiabc@gmail.com

In v4, the return from dev_queue_xmit() is the commit point for
completion. Until then, ncsi_rcv_rsp() saves at most one early response
in nr->rsp without processing it. On a negative return, the sender
frees the request and any saved response synchronously and returns the
error to the caller. As in the base tree, this decrements
pending_req_num for event-driven requests before the caller sees the
error.

On success, the sender either processes the saved response or arms the
response timer with a second reference to the request. RX takes that
reference only if timer_delete() succeeds. If the timer has expired,
the timeout handler owns completion. The sender holds an RCU read lock
across the transmit and any deferred response processing, so that
processing cannot outlive the network synchronization performed at
device removal.

Both High findings are pre-existing in the base tree. Request timers
are not stopped when the device is unregistered, and the received frame
length is not checked before the response payload and checksum are
read. I'll follow up separately on the timer shutdown in
ncsi_unregister_dev(). Response frame length validation already has
fixes on the list from other contributors, so I won't duplicate them
here.

Thanks,
Yuqi

pw-bot: cr
