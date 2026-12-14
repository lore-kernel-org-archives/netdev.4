Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247124;
	b=2xaj1LN6ALec48RMt/ZJdTfTm97WAr46wOskOaeY0TZXZI3jK6tLNJx5Gz/2jCX29AP+
	 NnH1Nagb1hGa2VZVIfU7apE/76JdWmNwHd6h5JIyXJKfCkia32Xprk1AA/HLoo8WQ7GRV
	 FWhAlv2prTwpcG+bNGRFZDZ3MjLyv3JNUXGl3a1PnPS3JgTO/rDlI+yfMPNdMdpBrkghw
	 dcSXyTf/Bcmhz+0JHYwOodPaD4T4xC0c3y4EgNbSrrkCMKDCrSMa7oUE0hUMR5p+t6ccs
	 ANGkrgx1MVXu+VFGTXmO0rlsH0QP5O6+fz10sEU55n2WWTrIY+zXJx23/PnOeipWYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247124;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bh7bUFy5qc0noaoSG65raHn4M+4BH9PD3LtnYvDdH7c=;
	b=IEEFceVc1iB3FP8ERdvC1s1a77An4+/Lui0E6jEiRGJ/CPKqb/kyZHezvoyHTPkaP+Ha
	 tWUvH6RI89AlgBMyt8w5T3DOfiS+hsnBledeoMui0uf8xsG5LTXnNui1zd31+ZQvAJQb1
	 h6sCjoGGhxb41Q/qiG2vaDJ6V54KTsWJbcgbY0YGx8nLwLVmKJ3xrqdWHpKsp8RIYQLSt
	 uJJ//0Whhd/GHD/jPgwojRAWdD0ompLBJxqYpFWLD6ViBBTjCLgGAXoBuqrZHZWePSGnJ
	 UTwyFJwxvQBG3XlSN12I/rlK4WfdyIBBPIxe0O+8KKicUda2QdmZXNbfnIu61Z203hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pk1R7Z92;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dXZPGzgS;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A259606A68F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A259606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pk1R7Z92;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dXZPGzgS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797247117;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bh7bUFy5qc0noaoSG65raHn4M+4BH9PD3LtnYvDdH7c=;
	b=Pk1R7Z92lg3ssrNTR61sPUQSlkjFwV0K+HxdAjC/ywR8SoXR/HZIQQ2u+prQTZ5mgpeqDx
	wmuR1AiC09gLvMIlb9ngcM2c/Ma8BCtIyM6CZzB9JmShSab2rl7zvXIm1zIwlbPJu2xjU+
	u+I4qoryOhcdVWDzRSzPgB6W55dA9ck=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-616-FxgRzFdmNq-o6JGwG-HmJA-1; Mon, 14 Dec 2026 11:18:34 +0000
X-MC-Unique: FxgRzFdmNq-o6JGwG-HmJA-1
X-Mimecast-MFC-AGG-ID: FxgRzFdmNq-o6JGwG-HmJA_1797247113
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so3152445e9.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797247113; x=1797851913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bh7bUFy5qc0noaoSG65raHn4M+4BH9PD3LtnYvDdH7c=;
        b=dXZPGzgSLaJfoiIwYmebczIgcmD0AWsqQhJQRn8fLG+M/HVYZXrimBEkzz7Z4m99IT
         DTz9/S5s09Mv87NCbhtdbY6l23Uup0RmicxVkcvbBSvSwgL2+lyFI0vIQErZv+HLj46E
         mtr969n9F/m62DV9Rjt/e7smTa8vTEyWpzr3p8tWPVN8AYLvuwHzmUHTGY9xyIK7pzhr
         C6FJKXNzAlcMdIlmqGET+qeGZ10gGnWJHvLydw03h1yZ1V2/LSCO+v8Y/mCfh7EXsjTj
         KaHwaYlVdUQEznc0UrVqn2d1EX/HkUOLbrwe3foMQdRabcjwY8lf0SMPK/ZCUOHuD38r
         TCuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247113; x=1797851913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bh7bUFy5qc0noaoSG65raHn4M+4BH9PD3LtnYvDdH7c=;
        b=f+c+XhD/t9/CUTyl67O+RWcRmcJq8tywtG4f5ytZXY3sv+mU+6gRmPLzbjZeVSDuYC
         2Bql0cLhu8muj/+Ae5FBgt83fJtyKrFqRKy+98pLUVA+XT59bN4w19nOztmTKER2kAz1
         UiAPhs3zOOIz1LqVwguD2X+CWQP3ZCPtEZFeXMfAwP7OqkEmBIqgfS1ZBCGHJY35j2aa
         4POoq4ey0bNcfg46e9kGwY/OnW9wC3ij+0EHVe76003dT1aRFqpIa/+NSUESCTGYaYg3
         SGSG2UM9EYZA7T3W1RP3DnapSHgSWRgdNenQmSLc6q2pDf9hiZ4Ux9sJm2N8OXi4H/FR
         7VIQ==
X-Forwarded-Encrypted: i=1; AL+hErF4VGk3MFdSUUOCy8CCHOWrrnTa3w0I1pmdwfedj4+Jc4YtgfQkfczjlnpuMmR1HiQ6QBLgIT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mjpBQ2rlbBjXhhYNnLBj3JjtQQUvAuURlaLnusarMMaDnlz1y
	hyKO3m+MbmOnLKXnkX4BHXnaH8SIxqTeKdzm2U7d9+u5MyFiAZFOZCSQgb8UfyeKnegtdSWXSPt
	oybs2vM4WGiiPYquLdxyIkzdso0rZIlbBP95eCr6ro0z5kxGMoNMMhBeniA==
X-Gm-Gg: AZFdTZfAmxbMfn6BgvTpEiHy+GQ5ncwL/tm5c16NhGTd6NxZiaxCnZV3eun3LwFARol
	2vZU/aZzUbI2GEedgI4wKslgRog8t8huA35SSS8Mzeq4IvhBJGFKvdcvPb51Qdgx81DQbSNY29I
	UTGdos5hExf6KtRXTPC1URPQedzRjqbdZn8qn8CsAQc35rR5nC8x9wuZxp508VHbkwkcMdYP69+
	vsjatamJ0cvSOMk0yhME0H2HtSqx+dz2RbU06Bz/HH/2EeRKTazRJiMAg17kHN9ouaEksdp7kMx
	Seex90H6Zn6ibMfmUA4wAxJDaUnUzUKTnfFlH/9XjHKVBAI1zuQ4d2AZYrtNZOpXO5RlVc2Mi/X
	VppiyNhar2X0Gt1qXvytw+Y9wl+wrun4V6b8YRL/3cqZM4JBYwWMunng143cuXMCBlDa85f5JNY
	SSPiHW3vIYhd0LeDbBOHL1mmog0DBZWHSCX6rXIIo8S6Zz
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr85489645e9.17.1797247113213;
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr85489255e9.17.1797247112835;
        Mon, 14 Dec 2026 03:18:32 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm269416955e9.15.2026.12.14.03.18.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:18:32 -0800 (PST)
Message-ID: <771dc183-61f2-42f3-9616-69224e9d54a6@redhat.com>
Date: Mon, 14 Dec 2026 12:18:30 +0100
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
Subject: Re: [PATCH net v8 0/2] net: dsa: sja1105: preserve the PTP_CLK pin
 function on disable
To: Ahmad Byagowi <ahmadexp@gmail.com>, netdev@vger.kernel.org
Cc: richardcochran@gmail.com, horms@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, olteanv@gmail.com, andrew@lunn.ch,
 linux-kernel@vger.kernel.org
References: <20261208002852.27463-1-ahmadexp@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261208002852.27463-1-ahmadexp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 01:28, Ahmad Byagowi wrote:
> The EXTTS and PEROUT callbacks share the PTP_CLK pin. Disabling one
> function must not switch a pin still used by the other function.
> Keep disable behavior independent of the mux selection.
> 
> Changes since the mixed v7 series:
> - Split out driver patches 1 and 2 as suggested by Simon Horman.
> - Keep the EXTTS code unchanged and carry its Reviewed-by.
> - In PEROUT, select the pin only after validating and programming
>    the timing registers. Do not add rollback after the start command.
> 
> Previous series: https://patchwork.kernel.org/series/1224818/
> Split suggestion: https://patchwork.kernel.org/comment/27445059/
> 
> Coding-assistant support was used to revise the PEROUT patch, prepare
> the local regression fixture and edit the changelogs. The mux ordering
> follows Simon Horman's review.
> 
> Validated with standalone tests that execute the driver callbacks
> against modeled SPI and clock operations, and PTP/SJA1105 object
> builds on x86_64 and i386 (allmodconfig/allyesconfig, W=1,
> KCFLAGS=-Werror). No physical switch was tested.
> 
> Ahmad Byagowi (2):
>    net: dsa: sja1105: keep pin function on EXTTS disable
>    net: dsa: sja1105: keep pin function on PEROUT disable
> 
>   drivers/net/dsa/sja1105/sja1105_ptp.c | 16 +++++++++-------
>   1 file changed, 9 insertions(+), 7 deletions(-)
Given both issues addressed here are present since day-1, there
is no H/W testing, and we are very late in the cycle, I'm applying
them to net-next.

/P
