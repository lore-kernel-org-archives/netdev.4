Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813797;
	b=G3h8V6p8D3rUGDb2H6tzRjHSE9Ro7Ae08glJY5R6RYZzNgWwEZIAOD7Yn53KbrObVXhc
	 SRx/84OrHoUZefkPEkGT2bNjYkvdUGsjzqbx6+7ykUKNlMft6/qEsY5WIyr4S0ek6M7JZ
	 oz3vAZ+cQ0poVGJBJZTR83WMlHHtiCHcYDvKG3dn3nvlAfNkLO9ObM/y2/FNkELm9wDNl
	 Q5xyG55TZrLvkcdZ3mBQbNxm892UXYwngkbam2waXAut0YMxskH6jBy2K7htqJ/jgXqqQ
	 w0v52vddoNx2s+l1FL9m7RnpwxQubylNWwmfcz6G0C9zQ7QbXRPqhpRY9S9EQrixqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813797;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
	b=3BjChdtVUfKpQlIf4BPFTi5htOBi/Ak+Q3sBQvtOvZcXR0gbo9GbH3kamzbugTVF6nu+
	 UZ08RdF1KaHkvzIEcKwup+Ac6O97PcrWqrZO/IcVtrWJN7KCiVsbe8zwRKieB+KjMnWfW
	 55N9WGMqFKkMzOOAbwCnzlW4HctxoSqKGrMq0pGI/uNuzb9mEUxvvRpWKIdBQS0MW0fSx
	 Bx6Zqk0MgN2DaO8TdDDaI5by4h0ihgT9cirkNN9KWGrj3BCvWMRWbgff1KwNmbI3v6ITN
	 W7QaanxLAYjVWGfTmYBBew5g1J27UJ1+x2xPe5oMrrwBXhB7IL1BD4GGzK7EQEVxksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bjCmrSJU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wv5Z5GOk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87236606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87236606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bjCmrSJU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wv5Z5GOk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796813795;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
	b=bjCmrSJUcaj3xHw9VIv/tdYrQ70z7zDbS6bfsSgM5ciUBI0u8kme3ttqi2g09QFKhkYg4t
	5XtkR2cVd4TzfM7OKCuHPxgi4PV721wp8eDgSrQT4n285CYnnaCw4gINGwPOSO7jeUutiU
	29RFh5jqAc9G3lO+M5HizU07B8iOO6w=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-193-i2CsMaA_NKG4n1iDoZyhJA-1; Wed, 9 Dec 2026 10:56:33 +0000
X-MC-Unique: i2CsMaA_NKG4n1iDoZyhJA-1
X-Mimecast-MFC-AGG-ID: i2CsMaA_NKG4n1iDoZyhJA_1796813792
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48df02b91f9so1336315f8f.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796813792; x=1797418592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
        b=Wv5Z5GOkwsLy0uoPyp0WEez4KQqIM59jGmnwXfUbRN3CkD+c8nA2QkhGltQ8+MIuRn
         LsbCvD9GgvUldIfxjmci6SEqYGb1HUR3eH0Yfi/srzUdguX9IJy+zKsrkkBfIyMdfT7a
         HgfQeW0eF8YpY0ZZtPDgZF1xNmCtrxr5uSUWRMdTiX/Ixttink7nr4Rh/JHUckx3c5yE
         awZ06Dc26znVmDm1PaN5RaGrKdlWh08qXiaerluRh5ezmQJXWyDlYgna0/nZY5wyrhRL
         RN/hVxdzWOLzu8OceWAGmjl1Kp4xnACde66NjFzMof1iyx3HtzWrH2QY79McMX/0AcwS
         eC/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813792; x=1797418592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UihoF7+dYVNXxOixOJVrjk3DI2R2tkXAGE3BL/DPr8=;
        b=vq/OA56+HjssqAm070+H3MVbDLzf0s/17VbFjrquCP8NbgA4qs1TdWsMKtcthbm1OK
         MdLygmtwMVFAW8Jta+YgkMZ5TgjRGkES12NXjEeo+XpCDzXDdIWm+lzX9xFCBE3GA0Mn
         Oe6YHk7mPgSEHmCeqKdenkVz7PUA52/TZQl+9f2dB93b4nGRUS/LxpTHVPq2zpS6JCBi
         UiDYKQCRvjGXH/GxgqD9TgoBTzzdBFX61KDhwttKqkKsFFrFo4N0AFKUY9bLN+k/KMT5
         fW7UnQff774GB7UdKnzhPCBWvjA4d5hciRRrGILL6iXc+oGzvWUiyIa31rHKicTh2rLq
         iFYA==
X-Gm-Message-State: AB4q+uGHs3048DQFTabddtKxjCTYXDSkQ6OCuqKuaq60YNfkeuPf8F/l
	rB34Tg2c4xvMnzdutH9+AipIZcOL20aGKqHnPMxKMak5flYtbQcOpj71wmyXIXVpts1qIlrMdNy
	ig58oKGWqetk9hlgtJWBUk8PpznCfvjeS6DNlxJ3YnvggOvS8UyyyZkFm4tXItrOrfW57OttEdz
	yHnMkGSP3EAo6NylxwdlgD/qFpdV0WemqSHix7pEk=
X-Gm-Gg: AZFdTZdakh21IqTdg/43/waIinx8Aya9WYo1unmxqEpNdZc7TYrsd5mzcy5N2aQ6k1D
	zxVU+mb35UIc8aUFnoKdWk3k/Lf9nirmHO/cK7h0iJ6F6sqjVCZ3ePKfgtiXiP0QzLHxXdUNEFL
	Bj8oGZeVYgBBw+BWOXyUPhCLakuBwy01Oeu9vYj3cURXGal76DSbglPreGPoBhzBhr3isVlAV4N
	AEyI91gzztwpRl6QDOTv6tcHVE6ZTJEclRhgtOOe4mcbNxpXcZw9GmA+ooghjoXXuCVzmbQ8+8A
	5+/qAB1TG5UQ7J+8xalQdgqeKFB7qClV33nyrfBiPJUI7DcqeVGtPex3zU0rdtf41TkgNQO/14P
	GfDOYsegR/Y/OIPtuV53sLwHhc2Kbo+eLvqL5HxBdFOhlWlZ/ylXWZ38AxsWvnhfNEfFyE9Z99m
	HlCVhL9io42to4nQm7pe/QM59CKE9GmwLua8e5SamKHIk=
X-Received: by 2002:a05:6000:440c:b0:4e1:4a7b:d489 with SMTP id ffacd0b85a97d-4e14a7bd4abmr380566f8f.28.1796813792508;
        Wed, 09 Dec 2026 02:56:32 -0800 (PST)
X-Received: by 2002:a05:6000:440c:b0:4e1:4a7b:d489 with SMTP id ffacd0b85a97d-4e14a7bd4abmr380521f8f.28.1796813791949;
        Wed, 09 Dec 2026 02:56:31 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm5318601f8f.56.2026.12.09.02.56.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:56:31 -0800 (PST)
Message-ID: <263b85af-9158-4cca-98b4-0cbc18abbaf2@redhat.com>
Date: Wed, 9 Dec 2026 11:56:30 +0100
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
Subject: Re: [PATCH net-next v9 03/13] powerpc/pseries: Add hcall numbers for
 multi-queue virtual ethernet
To: netdev@vger.kernel.org, npiggin@gmail.com, maddy@linux.ibm.com,
 mpe@ellerman.id.au, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, nnac123@linux.ibm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
 davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
 bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com,
 Mingming Cao <mmc@linux.ibm.com>
References: <20261201190216.62407-1-mmc@linux.ibm.com>
 <20261201190216.62407-4-mmc@linux.ibm.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201190216.62407-4-mmc@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 20:02, Mingming Cao wrote:
> Power11 firmware can give a virtual ethernet adapter several RX
> queues. Add the PAPR 11.20.00 hcall numbers to register a queue, add
> buffers to it and free it: H_REG_LOGICAL_LAN_QUEUE (0x49C),
> H_ADD_LOGICAL_LAN_BUFFERS_QUEUE (0x4A0) and H_FREE_LOGICAL_LAN_QUEUE
> (0x4A8). ibmveth uses the first two later in this series; it frees
> every queue with one H_FREE_LOGICAL_LAN, so the third only completes
> the set.
> 
> Raise MAX_HCALL_OPCODE so hvCall_inst counts them. KVM's
> enabled_hcalls bitmap keeps its size, and KVM implements none of
> them, so KVM_CAP_PPC_ENABLE_HCALL still rejects them. The
> tools/perf powerpc-hcalls names will follow separately.
> 
> Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
> ---
>   arch/powerpc/include/asm/hvcall.h | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/powerpc/include/asm/hvcall.h b/arch/powerpc/include/asm/hvcall.h
> index dff90a7d7f70..3b3cc9ed20be 100644
> --- a/arch/powerpc/include/asm/hvcall.h
> +++ b/arch/powerpc/include/asm/hvcall.h
> @@ -362,7 +362,10 @@
>   #define H_GUEST_DELETE		0x488
>   #define H_PKS_WRAP_OBJECT	0x490
>   #define H_PKS_UNWRAP_OBJECT	0x494
> -#define MAX_HCALL_OPCODE	H_PKS_UNWRAP_OBJECT
> +#define H_REG_LOGICAL_LAN_QUEUE	0x49C
> +#define H_ADD_LOGICAL_LAN_BUFFERS_QUEUE	0x4A0
> +#define H_FREE_LOGICAL_LAN_QUEUE	0x4A8
> +#define MAX_HCALL_OPCODE	H_FREE_LOGICAL_LAN_QUEUE
>   
>   /* Scope args for H_SCM_UNBIND_ALL */
>   #define H_UNBIND_SCOPE_ALL (0x1)

It would be nice to get an explicit ack from the PowerPC maintianers
here.

Thanks,

Paolo
