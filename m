Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183131;
	b=bXgQsRRQAw0Sp5+5tqa5T0jXlRXN0pODgpoG0mToSccTGEAZJ7urpopCaF5T3BjDYuqj
	 Fuz5TeedXhQrNOE7spnureDvnDt+iHtzJBnCRytcsCHYc6nsfKnAJLv8iSmSusRvCdWiY
	 wb1tVfqpN5GPQbVdMGAR7W4HfP/VeVR1YTkf2XQ6mUIT3sjYosA715b+WWKguWR9B6kMI
	 QH2D72zcwJuOr00r+YY/Dr4XSTVT3sUpmkIkJyURmDYy0Mm64Dl9R+N9g+qLPh5GEzs6w
	 9o6rWrKxjchpNvMKsP4ha0K7gJb+r+X0OdIyeHjT+DxDD/mNZfEReDEEd7/pllyw6cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
	b=fPNLu1njgpEbeqexSNT3RP7ipWjjtHX7jRiNpuihVagxxyXDP7VQlsUuaxSb8b+Wdt75
	 SUg02fMv9BOOI1z+kIceesBFRjac1cgAaqGnAiRKtSmo9j2Ry4HQJMu67/ZW1vSR/E39d
	 /Zr+FXFgvtESE8JTMJx2mB/4H8Zlfx5/MjeYeBEfbJ4sNSVMkhM5Hx9vYpz0QGQ24BOtR
	 Utf76OfmSf/nUyMYqWHyi6Qx3YxosMFnDmSL6utyPWmvMvDKZaKFN05CdDiamtGXj0QdG
	 vnSEDpbruRT6pW+Q2LJbVKpsMUUpQctDwKBdcZqOxslmvO3kjcjO3Zgspda/IytI9wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptve9VAe;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E12606A338
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 07:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E12606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptve9VAe
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso6096802eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 23:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183130; x=1798787930; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
        b=Ptve9VAeLrL93nAEMrUxikG9uIpuV1L2UV1P/A0ZqKHrHxQhYu6R1TaUIpfpqKa4W4
         nRQXrJLhfUTdLbt+7jsK6wnwlxUmNLsvR53hgrgfwNRTswAEFyqb9bO04HO0um4YZ7ZL
         2hDjoBCwAaFr/DaWnkBfrT16d08QV0K8fc0r3Q0AWQ9nlU96m3wAXd4CvYE9V1CcsF5V
         qEdBytf/qieW2c0X7bBQsqS6VkYKYttSmAYAFlPjmyyYfBhYKxlNJIWZnfJCveCeTWWq
         j6Ih60/G9c/4DgdlcFBRvEgRt3CRHBOtfgUi2NB3L5mqV1wUmq2d6/PvYdaxb0Lb7h+q
         2EKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183130; x=1798787930;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYNsuv7pEuB8n32ROT6kJHLPeCzDMB/NT446Mi5H05Y=;
        b=jK9Ui/UwX72jkRPWyadkhQ89CvLHs7rIMWN74JVub7sEmpIqqFIQAPAZUv911IdR14
         +Mv8gFGJyDWOnFejPw9TkpKEFrovfil+ntX8sYa75/Xn/lc4NTqBvqwkwRW2hp0EEEvi
         FPkk1/O5GsVcFNoY5wmv2WRRfC2XtQLcbXmQlsch5mrNPP8SxiNvfhFNef7Rlw2ayCfz
         yQ5Hdj1TZbMrjG2hOJAjWR/yWboI4g+hxJXuqQCKxAghC6c4ooB7jYm2UXL4JX92AJrh
         JhG5dqWuSIc2YuTZfv94biGugh3CpivUyviZ6PvP8HSL6ULsAKSkA9tYMcvzrCxWns0/
         A1aQ==
X-Forwarded-Encrypted: i=1; AL+hErEP2cUiQMQzo5dKLk/q5XPV+qh6gMami7NUpSxXeVyPkOMDEn3IJ44MVDjvfGUmZgrYeXl9Q/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQYWQ8dlUGuynfODWhUHY2zaAjtmeIqNqiqmgYU8tOyEJf87NQ
	wqL6+6jUCs2s7s+Fqhyi8zAd/QpZhV0S6Ahr/nWJh6ZAFTujZ3bm/28r
X-Gm-Gg: AZFdTZdwU8XvOQ9+Ku+AAMO7+GbQZnrlLiNmrL4jggvWPI+MXMKqtt2+ulZRFLvaioi
	VXN1vSKAN8rR1yiQklKMyBCz1GkA2iEUF3mIZ/MHcovp9OQwtFvAi4I8/wfiS3PEsGO18FW42AU
	P5EHxu9TCjKJz4ib5x6QrNDEGqCaXQM5qMcYcZtFHi6z0CItfx8THSxzIgFj6tVv0ndm/KtAIO/
	s9N5v4/3O6sCE4IUwIY6xJ0X6wT1YgBn9JbER0qLfcYmywRqIm/ow4KgyQAoqE+J8o1ciGIKtie
	dS9IzCj7y8H2nDgG0HITnBIWOqXRfTshjdjMcjjE0kKZi+0WZhrdRMiz8hn4+Ixjh+C6wTKTbxA
	w0lT7M1Qm2UrGwUgO2KV9llEfZRM/BHtbM0XJgsabJAPLTYGQHx/lKChOeOICRNEeL23rLqPy5x
	ZtiQcjENAd6kGt+cofBfuJxk8uMYeIqCPPz3mV+PnTCCPUWezjqaw766rSA6O3Zt2HpcRCc4FAl
	ONd/XOwSAxSW8ESPjW+CZUN10nXXKHu//HJsOP5sw97EgPFOCAY/exWx4zXHcF3VUnm3v6P4kgS
	Et6+qo/t+xMi0EW3RArp3myE2w1paRCPQRxmSJm6WhEADjDht4bTmhiI+9GKI/Rfgm2xH1VkHKU
	NCdDHLKzolLY2MIkFZWl57V5/n3cCY4AlVn7EMIeJ68pe
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr14606943eec.28.1798183130349;
        Thu, 24 Dec 2026 23:18:50 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm12438174eec.2.2026.12.24.23.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:18:49 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
Date: Fri, 25 Dec 2026 15:18:30 +0800
Message-ID: <179818311077.1313681.13179927149265891617@gmail.com>
In-Reply-To: <179808258570.179043.2382539598652810530@kernel.org>
References: <20261221032225.43089-1-shunsheng1218@gmail.com>
 <179808258570.179043.2382539598652810530@kernel.org>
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

Hi,

Thanks for the review.  This v2 patch has been superseded by v3 [1]:

  [1] https://lore.kernel.org/all/20261222084816.1993819-1-shunsheng1218@gmail.com/

Summary of the concrete changes made in v3:

> - [High] The new drain of orphaned dev->done skbs can hit a kernel BUG on
>   a FLAG_AVOID_UNLINK_URBS (aqc111) device.

Addressed in v3 patch 1/3 ("net: usb: usbnet: avoid resetting BQL queue
for FLAG_AVOID_UNLINK_URBS"), which skips netdev_reset_queue() in
usbnet_stop() when usbnet_terminate_urbs() did not run and in
usbnet_open() for FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the
AX88179A-family driver).

> - [Low] This Cc: stable patch bundles many independent fixes and
>   behaviour changes into one commit under a single Fixes: 04e906839a05...
> - [Low] The commit message and the usbnet_disconnect() code do not match...
> - [Low] The new close-path gating in rx_complete() and tx_complete() is a
>   lockless flag check that is not atomic with the timer arm...

Addressed in v3:
- Split the series into three commits: 1/3 BQL reset fix
  (Fixes: 7ff14c52049e), 2/3 EVENT_UNPLUG preservation and gating
  (Fixes: 04e906839a05), and 3/3 disconnect teardown cleanup
  (Fixes: 04e906839a05).
- Updated the patch 3/3 commit message to match the exact post-unbind
  cancel_work_sync() calls (kevent and bh_work only) and document
  netif_device_detach() and usbnet_purge_paused_rxq().
- Clarified in patch 2/3 that defer_bh() still queues bh_work for
  completing URBs and that full teardown synchronization relies on URB
  termination and work/timer cancellation ordering.

> - [Low] Point 3 of the commit message says that for
>   FLAG_AVOID_UNLINK_URBS drivers, 'bulk URBs ... can remain active'...

v3 removed the soft_unbind mention and replaced it with the in-tree
two-interface CDC status-endpoint case.  For single-interface
FLAG_AVOID_UNLINK_URBS drivers (aqc111 and the AX88179A-family driver),
USB core flushes the interface's endpoints in usb_unbind_interface()
before ->disconnect(), so the down-state usbnet_terminate_urbs() call
in usbnet_disconnect() primarily drains orphaned or just-completed skbs
on dev->done and ensures bh_work cannot outlive free_netdev().  I will
wait for v3 review feedback and, if a v4 respin is needed, tighten that
commit-message phrasing and revisit Fixes: attribution for the
pre-04e906839a05 teardown pieces in patch 3/3 together with any review
comments.

Thanks,
Yaohan
