Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798787865;
	b=BF7uolLiHXa0Dwel5eiqCMtxyRnUKdcPilVuz7mFqKIhDxxx1L0bDhycphFSJZR+LKd8
	 ICpsSBizTXT2m505vOi61GDDe4G4r7lvVJ42fgMzUh/uzPXrh8Nxn1jJdVU5eG+rPsST6
	 T2DZ3AWyaJQRvtQ6yR2G2Y/xnNoag7rDnti1StaBRL0LAgMoGARcvHXZdhGkuUJiptBLo
	 8M3K8RL/9DVLe3pEVcQRntSFg3HEO4eCtocUQUQA+wcgDvoQYvfVQEqm3l9i/qOhb/L9c
	 p+0iyxztYLBKFAk5fmuVPSEVgx5u7KDgn1DtSlXb0hlcDOwG8twnZoPGwl076jI4g5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
	b=VfpNk6AvgjdSJd8TKhOPwLrP/woqC9osmEy4ajHOqpJ/LAVBbeL+glP1gJE2jLrvieVP
	 VrZ3Loo2s+s2rm/r7gsiSwA8PZS3XFMmSNZXKe09GHd0B4ap6PgXWmwJgu3MUnfK4414v
	 lBiOy6+LJXU7FMOKfRHjokd/IUGO47co1uYDpy7PYZZKxviwVu/9wOuf4R7xthkV3b2E1
	 yeHMJzxEddq0S1bkGhuLZf/husjtNYQKDyUUhwsltMUilc+PUihgjxtMxADnifh8gFI0d
	 IRuiRmLPe3Qacwv2hi1orv3EkcspbA36LtlCbciZrL9CJqP+/G9sDaTw9OzWPsn6O4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHuaTnh6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F291A606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 07:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F291A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHuaTnh6
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso7679441a12.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:17:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798787863; cv=none;
        d=google.com; s=arc-20260327;
        b=NONGRE43YSWgFRpLBsAwZiKVuRA0mAbTMudEb4vfMpId56MceVACfJ4YDgP1nlriqL
         LfVRLuenigVff3/ClkJeupieq2glOyi2NisYdc27UMRs5KkJaBE/idfV74Tczvp71ewF
         LSMcw3Fq2sHryCquaQ4Rip9W6G8VganNW150XB4eC90R9fWVjLxTM5YyuUN2bjaQYZbc
         +yi0EcmhZuMKH4tci3lgLxbZRjMxh9iezcSBP7g0pDAcya1FmFHP1Dk6OgdBEyId0q1h
         Tb2IRdRCgoZlvy9VSPcvbuOnM2puJRTyzW4nI9RqXtv0C6/H/tOhf2X6tRMxzUEES8rD
         a+hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        fh=TOlkCERjGMwhk7Us+vX9TuVjeri0+7V2A3QcsK3lyxo=;
        b=PAunp96TQKAr2OOYv9Yl5vC5Etj6UoK/CCW8FOo92wnmhB1Z32anW+/1ZtQ9BjcXF8
         mg6O5SHDcew+V2nzWLhrl3zkOwI73glnLKemoHOa/1zU1jBlC73FJ6RfYNSIARw1as8f
         lnxxmCKBdIUakID8M3r8ONRJMhkYu072aDmizSi6hfDmrTBVkRSUHrWfUVvgqt//rqij
         fom/yilF4LIujBKZ49Horn4mYPHGqlJ/9M/ItVVONj7UlsTrhPs0DKZEhfKS4kB4d2b0
         OqbBcX9NcdrwPT2DmG7z4DlnSW34EDV2x6Z+0PA/XpSf4yo7bWScSMEfBaQ0fROAc4JE
         MzgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798787863; x=1799392663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        b=ZHuaTnh63Dtp8v2+N/zKAhYCsW0FtRl39lqpp0n/PrXM59EULk0OvljRIu3OYY52+y
         LpuLTfa3I6kFiIJ7P0SF3362+lFKCEASDOEKoKUFIlog3OuZHA5+db/bTFSQ9OKEX2NL
         vHLg1e4RQfnPCWvXpp3dNkeFiGuslnOqOmV4PJoJvwZRCv0+oNIsq4eEUpZRHg4D8bgJ
         QPhi9kIGSXsyK1x++7W6F65iJyJEsBP+if6ZoF9WQAOxoqpjbh1DqCymWNFgeEwNNPBe
         ih1q2zPNz99STFQ81AOnjDu31Ufe3/egzatFx5mizbzaSdaznrZJe0hM1rK1ieFjjMWm
         ph5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798787863; x=1799392663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        b=f6pUmV7tLqYfu/xJdq3eWy7/ZKI6iV40C2Qjephjexbt6756g3sCdpnPJ6c/zGsvJl
         S2Lo1tmdFPJcZlUndYh2pJC9gzMC7w7wnl2t9lEQsn0ZiubcrAv04aL5C5J8BsybeAYf
         W3xHhImgm4q1jipmXQVY0aaxc9KXNBLGfw0UktYkvpaMAh+nFY/7WyNbQfhwTCfE0Tqb
         EpHXNOZxRuFgXrrWL3cDzFr3G4LPr8X7FehiqPCQfeptxRqPaiqegMGvK4DNb3d8M/x7
         u2PzeV1hOv/kyDuu04/JBAx58RCb7Z6/WlCj0ULAFmLAtp3nAdZyDQQh3l5VDOMUnWBA
         hPzA==
X-Gm-Message-State: AB4q+uFjDINESte8dKND9ux4BLjA8wzEzkJ+9mW+W7RTyADg7eXzAkOX
	6qMOurEcdu1cvyA8K4h23fV6Quv4zjYVuvwDUhOUl176uf/yIvmV3aZ6VyQh+kQc7CfoVT8/aee
	v0RsEQB4nEsuFXzfaVCQT2ul8TKk/dFE=
X-Gm-Gg: AZFdTZdy+CwKNPuA7OGAFVDnm78Fg/vMwIf08hBihuY3lm6zsJM5w24qX0ljlILPUAW
	gyewD6kFyO1/JtlVubzsWJtkqRY9TesnZCgj3C0FL0WiHEIMFzO7eZ895y02HjbxF9eo0jnrnJF
	VnUfO6yxNffOJ6WfXebecl+3f5DR5jfhgNE7md53QRTF52d0HufmOomIg7M5XzQtRh/K2ZYV/qv
	daXRvjrlSGeXm4wh8KJsKwFRoFZ5OTg0UE/F2qmZ/DOz5dtk5BeB28PwMs6kHhQlqhjxrcDaqxI
	b8hMD5vqRW6e3UTzyZ5ETRkY/gWqbkYPDsEy7KBKeI0V9KFJg0zJyyhL3uEyNtiwLXmDjNfoBav
	rQ97l8IlpQs3rOyEq7dBPd2w6Kqj5vMO4FzflavnZrMjUlEh6jgcJU3HRXA==
X-Received: by 2002:a05:6402:5c9:b0:6e4:3e6f:c211 with SMTP id
 4fb4d7f45d1cf-6e43e6fc3ecmr283405a12.40.1798787863289; Thu, 31 Dec 2026
 23:17:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101065211.22132-1-zayy4699@gmail.com> <179878653793.3287.685754091335599944@kernel.org>
 <CAJYdxaprVgQPZ06WNRSk9wyZOM_jjF2qJrex8xSvwe7enWa9ww@mail.gmail.com>
In-Reply-To: <CAJYdxaprVgQPZ06WNRSk9wyZOM_jjF2qJrex8xSvwe7enWa9ww@mail.gmail.com>
From: zay yar <zayy4699@gmail.com>
Date: Fri, 1 Jan 2027 13:47:31 +0630
X-Gm-Features: Aa3M54qFwYbIPLljjMup9FReJ15s10yFukzH5dMcpXYWtOzV4ZFGHCmwLLFJ_xk
Message-ID: <CAJYdxapABGNLniyRmiVCPFeq53WHp2njnH8FdLtLssODF-g2qw@mail.gmail.com>
Subject: Re: [PATCH net] net/smc: fix NULL dereference during DELETE_LINK handling
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, alibuda@linux.alibaba.com, 
	dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The issue was discovered through source code inspection of the SMC-R
DELETE_LINK handling path, specifically the interaction between
smc_llc_delete_link_work() and __smcr_link_clear().

I reproduced the issue in a two-VM SMC-Rv2/RXE environment using an
instrumented peer to send a DELETE_LINK request targeting the
receiving link. The unmodified KASAN-enabled Linux 7.3.9 target
panicked due to a NULL pointer dereference.

After applying the fix, the same test completed without a kernel panic
or KASAN report. Normal link management and connection teardown were
also tested successfully with an unmodified peer.

The crafted request required an instrumented peer. I have not
confirmed whether an unmodified peer can trigger the same condition.

Best regards,
Zay Yar Htet


=E1=81=82=E1=81=80=E1=81=82=E1=81=87 =E1=80=87=E1=80=94=E1=80=BA =E1=81=81=
=E1=81=8A =E1=80=9E=E1=80=B1=E1=80=AC=E1=80=80=E1=80=BC=E1=80=AC =E1=80=90=
=E1=80=BD=E1=80=84=E1=80=BA =E1=81=81=E1=81=83:=E1=81=83=E1=81=87 =E1=81=8C=
 =E1=80=90=E1=80=BD=E1=80=84=E1=80=BA zay yar <zayy4699@gmail.com> =E1=80=
=9B=E1=80=B1=E1=80=B8=E1=80=81=E1=80=B2=E1=80=B7=E1=80=9E=E1=80=8A=E1=80=BA=
=E1=80=99=E1=80=BE=E1=80=AC -
>
> Hi,
>
> The issue was identified through source code inspection of the SMC-R DELE=
TE_LINK handling path, particularly the interaction between smc_llc_delete_=
link_work() and __smcr_link_clear().
>
> I subsequently reproduced the issue in a two-VM SMC-Rv2/RXE setup using a=
n instrumented peer to send a DELETE_LINK request targeting the receiving l=
ink.
>
> The unmodified KASAN-enabled Linux 7.3.9 target triggered a NULL pointer =
dereference in smc_llc_delete_link_work() and panicked.
>
> With the patch applied, the same test completed without a KASAN report or=
 kernel panic. Normal link management and connection teardown were also tes=
ted with an unmodified peer.
>
> The crafted DELETE_LINK request required an instrumented peer; I have not=
 established that the same condition can be triggered by an unmodified peer=
.
>
> Best regards,
> Zay Yar Htet
>
>
> =E1=81=82=E1=81=80=E1=81=82=E1=81=87 =E1=80=87=E1=80=94=E1=80=BA =E1=81=
=81=E1=81=8A =E1=80=9E=E1=80=B1=E1=80=AC=E1=80=80=E1=80=BC=E1=80=AC =E1=80=
=90=E1=80=BD=E1=80=84=E1=80=BA =E1=81=81=E1=81=83:=E1=81=82=E1=81=85 =E1=81=
=8C =E1=80=90=E1=80=BD=E1=80=84=E1=80=BA <netdev-bot+sinfo@kernel.org> =E1=
=80=9B=E1=80=B1=E1=80=B8=E1=80=81=E1=80=B2=E1=80=B7=E1=80=9E=E1=80=8A=E1=80=
=BA=E1=80=99=E1=80=BE=E1=80=AC -
>>
>> Hi!
>>
>> This is an automated message. This series looks like a fix, but its
>> commit messages seem to be missing some information:
>>
>>  - How the issue was discovered, e.g. hit in production, hit during
>>    development, syzbot report, manual code inspection, LLM or static
>>    analysis tool scan.
>>
>> Please do not repost the series just to address the above. Instead,
>> reply to this email with the missing information, so that reviewers
>> can take it into account.
>>
>> *IMPORTANT*: If you do repost (for other reasons) - please include
>> the relevant info in the cover letter or commit messages.
>> --
>> The evaluation is done by an LLM so it may be wrong, if you think
>> that is the case please reply and explain.
