Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798180902;
	b=f09NjOW3sxkPnS7jVUO5tyBaQ0NcSuQNt9duPB7ZSx9dqRDld1WitX2A0/SaR8SPEKJf
	 C4uMA6jNXzxl9YTR5BZf3fcO6QucMPMTVYB9EzvlbGybhQZ+5KahyUqZT2YXhXcDbz7Cm
	 D+qlnLLUw+K+ow+9msqLmwE5DA4Tm0UATiNPE0M5dEnBRCkFxB06gUEN8UL8zEGescN77
	 /5DoS5EtSAaL9QevU3llC3j5zJmszpwV/jguhCUurRgBweKTiooGToFhDtRfsvBKPN1xP
	 er3IYR5ng7+stY4Q97P3X+zhwtGc7ZFXdEeZknumD3EYdZyJKwlcoCc63r2bsy7wMMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
	b=ApTjk8sSmRrw2CZelLaMwtkX1WACMAtChZxk2w6Jd73QDzycHJaJzbk7ET6UlceFlijM
	 UjsG8WzhH6MEwKxNp9u/2972OWh/Ht98E1tdfJhKIRdkrZfrbXY88P6E8XrAWYpW8N7Kk
	 scXB2LLbvqXfhmIUu3pmSiB7NetYDVLZh0px03k8dOgliVOnRHB18HyfLaNYCDHITI/13
	 yaOPPthFpvz0kyjo3ojrhaD7yEX0xW2w+EZcGsOFnYkluOFGuGaVaMVSeAzFCrNcmIEMe
	 b4rdXf6bM+JkLgp3L3NY31e6QYatzpRDHzBv8Gsd/j73LkD6EDEKJLzvcdf3yhvJ2Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2uBrUtH;
	arc=fail smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01657606A320
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 06:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01657606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2uBrUtH
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-6821b81b5f5so2383890d50.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 22:41:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798180901; cv=none;
        d=google.com; s=arc-20260327;
        b=GwBEPKHOcW7oCQ0Js3wFF9pvuH/etEZWdNH/Vfy4lcCbvvSkooRhZYSjwF6Wp7ZrsO
         Utq81a6B3Awu4+K7Ey+B1NSRmbgOkLG7z+b571AAIjw8ombcl5LfJjFCJ45xUSCIRku4
         rCvsgTf2qZC4NsUUrYGakmeOkaZ9iOPOX0DQwh3r4Wmp8oacIq2Ql+qevebDmZvAKaTN
         DzqCPtyl2c1zsmCtROsGGtErVi50TorjjV27dTtBHSNY5xXBsulH+0o8qHMVRcei2duR
         u+W8lLCdF2X9YDHkoMMpY3knC4E8F5D2CsTZ5Q1aRS+iySsS+ZGFi/WLzMvZNQ/9swl+
         rKbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        fh=LzOnPjSdoOiC/p+gLvwMCR2WB1YGMjTzfvSH6eiT808=;
        b=dYGJPl4dW2FEJ5TC4AHvbbQOAnqGxsfRVQ1kuPPS88DsX2V3+yriNq657DitZxU1Ft
         yL3z4GqojM4Lgwjmu2yelcdPI534XMrWYtPup6of4zxKmIB+b1oXl+Tm8KDT5mpPR1W1
         3YTn4vu8oxTF6gz5di86RvFMazUPdnZAQPDC8+M5pFtpXE4FyxlieLMA3LyZlfW2502+
         yyglOK4Ms2bt/SNtfU72z1xwK6m5fThhyXiFlI09MQNGM3STMUJ6drFGvvABqx57FXW/
         /H/9wQpTlaG7PO9ozcetxsZTnom9aXf3m0T9T8GPWWWaStYAXhoIWxGZJE2DOwxUZjX7
         UtpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798180901; x=1798785701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        b=J2uBrUtHzqKPs2IkDWJ6+cVUbIQZ1aEF7SXwuF0LUf+fK7Q/OJ28U7Ua3QjLwmzHKF
         odq9FI+GmtXSE2NeKzdUgap+2LUTkuUOcddp7d4FKIWMl6UJqZOk592bZgPaoHXDwIsd
         DhTr5UyRe9SU39+OUOEeSXb6M6HXXyPGNXi3vChsljiOw17kzCAuOOAAjgvs+1VbaqyK
         Bt6udTLTg1hKRePWLul5Wccq6RJbVnwjeKyfcYgxYHV7Sr+i1GLWHKx07kbE5LNxXroX
         n1lInjh7TTCmJzrJbnBN7yBtV9jKx4LrrWnEtzKiKZp+HJMTIIqqxkt8Bf8F9sdXd9uA
         eFyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180901; x=1798785701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        b=aDKF5DPWdmCVjvUuOabECYHTzBRR8F44LAnit5uucgKa2chYcO3bf/JHOvmaEPrulQ
         +6NxGQ2ugjCltal1fPlSI+/97KQmhys1IkcLlrkR8/M+kLCts/SuwZP7ltJq35+uJM7Z
         OxP4sr5cJOB1Z3/oazi9I6wpF2/v+2OqdYRCL2/LgqoO3vhobXxB2yYDj6d22+VR4lsx
         gMWdNyK50MhMu2DtUHekiBureDIExhaIYtenCBhjQa+L+nObMXsG1mTnwPL4yUeH6vtz
         hnXnOwZGU007F11NYmLY2pKkb/Sbp3RLUR5UhSvqjMdY5YHOLHAZ95bCjoWs4jftaO07
         Q3og==
X-Forwarded-Encrypted: i=1; AL+hErGSiKo5vbER06RxOnijyxtPf747ytoWWFFYTfE3ZPDRPkmE7Rh/0ZOmLGgeNDj+4qSQVt/GepU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG06ZP6N5RWLHG68igKaUAuGmV9AocJfG+IB7SsCpGCaaV+Gqv
	jSzeL4Zsw+HABp5j9XPlNWQa74WA7B7/+L0OdbnxnUGPgeH5+QVDlB5jY2uavqBSFVac483le9M
	FcweywHbBF/t/ddJuHkjuX4/hODZqpkc=
X-Gm-Gg: AZFdTZeVvucAh1/Wer9nJC1vANCL/TDV73o67lcNxdrWRjYFvFTA4r+BG4pCGWrJa/7
	EvFVwPXUGSms6BTQLnHU0ITO88ChgVKmOZ6eloIJB7+7eA7AlztXgBxd3MZbO0j+0pzvHtGoLiD
	8JEZx1NlSpTvRqxJOy6zyD4y3iUrSbiWrzy7252+H0Yiwduyhw5G4ada6LLV0nDmmi7RfaJ9+h1
	AMK560SPaJXIF/eTuRMqxsr77XcASD5AFnagMsb1lX+BjuN5iGMgbds/Ws3ugYzaa3AYfRauqE1
	+2PyjuuyB6xlIQ7+1fUY77Ev8AHLDo0KFvHxLWtVQWZnRbOazuy7iETJHYwkJvVLvl9CoX12m91
	aLNCig3JYwtKbs4n7WG0bafZvK0mFq4sgk0HzJ1sqPc0JtbeYnzTf6RwxIkyL
X-Received: by 2002:a05:690e:1201:b0:67a:5ed4:9507 with SMTP id
 956f58d0204a3-6820ebdf14dmr3681639d50.93.1798180900989; Thu, 24 Dec 2026
 22:41:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224140550.1456835-1-congnt264@gmail.com> <179812133260.3287.123287774755421506@kernel.org>
In-Reply-To: <179812133260.3287.123287774755421506@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Fri, 25 Dec 2026 13:41:30 +0700
X-Gm-Features: Aa3M54p7gelVmGZKHCMGknfDr_RWx7T5XOQODhEpr_iL1qdu6GefHxkDFxnCU6g
Message-ID: <CAJpJ=Gs85vU0d891dWnG7wv9cnsN4d5yq8n09j-F5Fo-jx1bRw@mail.gmail.com>
Subject: Re: [PATCH net 1/2] nfc: llcp: free the SDRES TLV list if the netlink
 message allocation fails
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 9:08=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

Both issues were found by code inspection of the error paths in
net/nfc/netlink.c and net/nfc/llcp_commands.c (assisted by an LLM
during an audit of net/nfc/). They were not triggered at runtime;
both patches are compile-tested only.

Thanks,
Cong
