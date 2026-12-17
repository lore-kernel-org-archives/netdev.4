Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533429;
	b=sU45LmMv3CKKdROj+LZHuCSJ3UwqV0gGlwQqJPSXArjBcPvF/mD8CFmivFob8p/1DhA9
	 rMppCh3L9AwRQb3XSb+QCvIvVktYjZx074+uPEZn82d6JLIupUDkOZplbsaU/wJulD1//
	 5D2TpSiKefw+553HlN1ETTZVOPDPWGggiKx1z2qg811R5HQ1V111reISHp2qjTymtUcb5
	 XT8go9s0Ra2qgXk0h5iHRjWBAOfqjgB0GuTM8vHJ6hfdpyWJHUko0977C+0SLxkS5Qh8C
	 SPP59PdjuHKcyt406IGWiV3owxQKxpSd8S+Kfk/olZVA/VKlh5sM8WHWXlt5fCXsRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
	b=rYyMNINdf3GaLw65EuEfdmAkIOoe6IJgD/ZnrJ4eA3W+Is96yv/cJk8qCc5jJrwxvz/D
	 omC//IsT+V9mwKRsH/v/CdUqkGB09f/xktD1FL6Ju1QNq3VjMkX5Ey3P8IawTmR0lhQH5
	 HVfGaScNkCxVWLt4fJF7HJV+rKLt0chkZaAOV8z4qNIIL+2brJkDT6J+BXib3SxVeDbVL
	 nODKmLb4AE0tszwkdi3ulkUTtqAFIxqowI8l0Rk2bH73a5eHZe0oNMrNE08Ffg6wkCDDI
	 cEX7LpggCNBVNRK1c+5ljCUtm0MEVoTfLlLP4HrN/OijG1LDnrsNfCG0dpQLTOoPWDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIXZapDX;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE37606C993
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE37606C993
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIXZapDX
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1241694c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533428; x=1798138228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
        b=YIXZapDXJkWsxOkwlB/jLkIXOYqihYNU43VKbS3nDT2nv1R3Im6zkrIbcGBB9mXCGf
         n+WCWU/anMbRZNmLpXCtxtq2vmX67kB/ToYXxNOv9bApCNwyKUoqI6DhPoDaWV+pDLW+
         2rz3vd7l7V592OhihBtfKmFvJLEjOVYUqZDajtQbUfAX/aZrbMBKaOmV5IRLCjmsZxyh
         OiPFdL6q84Hmx/M/649dF2ZQOwA1sgOSDfh91pbIsRFLCXjFECb7SE4gS3OU539jXkbQ
         Fc3MhgwBAL/RbZTQfnvKQW2zsX9ebL3nbyZwy87fUprMmhUUsi6VVq/dkpXHdMXFTi3r
         WE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533428; x=1798138228;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
        b=sPiJrckdr3lBDBeXzjtXR6iqQVII9QWPMxit6n4w5QAYcRxHL9if2Y0KDK/12iX6ob
         zPHdBFIVk97cFOVY9VrCbQ1QMWdMiYYhEn3TzhLPQ3Tdx4B3vbHMwuCZJdRZ545sH+7u
         3UTWDXhSM3vsy3bAMd25HarDH2DYH81gjyEMTZyG079xjMQm73jpMFroZuTAdnS589eJ
         myCKAakogXZ2GMYaNcYhsZGQgjSfdZY3ObbI5fivpviv404Ky6sfn2HioGD4q9PESBbV
         VfLC4X+mk2ODf5e8Z1R2WDWpnorwpnGxihx1Lgz3x7kUe+toOjxcYA+Ggh/4F/i6pGfo
         hblA==
X-Gm-Message-State: AB4q+uFVaIhsszF+bYz2sEnMnbzVaJlzHuz/wmHkHTkRDTQcWOcorIo2
	GK8El5wc9KTovTmrdrckn7tC/3RgTiKuQqgUrkrR3eQJA1SXgqmbkSjN
X-Gm-Gg: AZFdTZf9ah430qp0FQAFV0dm384QzjnX5H+ouwPhRd2KUB/OJhtAtjDodfqabNQXQdN
	Wm2MIAMCf7CFws8PrBA5S2wlupC87Z2yxkDRrMxTzPBPRvTdP/3kRtjWmZ2dMI0+cXPWjoawi9b
	QvGOY8R2A34z1+dYLRnaSQcJC6vD4zN/qYWmDF+YTjnj7V34MHgqQKmNTdtsyKAKYwpCRdBj3iC
	apul8T2ybcPNAzkrHgapNfgmEtoD6B0mpw5R5MEqacPYPdYRtz7heq5CPICJiTtZ0YiJXtACXuc
	FPk8gYYE8aIxDavMsl32/07Q1Xg5xnzgpBXgpfau0f1AoFHw5nm84Vj/NXKRwBJag3C8q1MVwi8
	2VIC+IZVxw2PHb2sDJD0/g1/ubcExdQlEPxaeeLmiUaalcIadtBW1OXJVJsA3YucjbT/HJ8f14F
	+oAUpxmPvY90JaMQrU8WCENJCk6+vgvpAohchDgFoB2Z1KoQmu0TsZtggB/CUGSfy4DKxngNDIA
	EBOpPtJNwKFN3vAdPpHNSJ/MNB5gT2S72+7CULBLA1pukO2h106G3SZ03+aNbAiHbGWbYzf1Hwx
	2cCboZzSKIVXfhQSI/z1CzPhFH9CuVTaC/JrXbmQfXuA496e7Yh/024eF13MprrrdH54lxhb+g6
	awBIxLueisq0P8M1hmAb4cIYNHvVwN5YqbSXEydMXBcE=
X-Received: by 2002:a05:7023:d209:10b0:1b7:7e58:263f with SMTP id a92af1059eb24-1bc0c20428amr2348852c88.31.1797533427682;
        Thu, 17 Dec 2026 10:50:27 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm19310635c88.5.2026.12.17.10.50.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:50:27 -0800 (PST)
Message-ID: <105cd079-efe2-4a60-ac67-12296245c27c@gmail.com>
Date: Thu, 17 Dec 2026 10:50:26 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 03/11] selftests: drv-net: tc_flower_police:
 Test that rules do not leak
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-4-mohsin.bashr@gmail.com>
 <179751860732.3147.3052125380687529423@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860732.3147.3052125380687529423@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] police_no_leak() sends bulk hardware-offload work through the
>    shared cmd()/tc() helpers and never raises their fixed 20 s timeout.
> 
> --
> 

As responded on v1, any value we select would be arbitrary and hard to 
justify across the variety of devices. IMHO we should use the default 
and circle back if a device needs more. So far I have tested the series 
on two different devices, and both finish well within the 20 s limit.
