Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160529;
	b=JyOdwld2uxfKAV0BrVxTOI3DLPkirNJB6sK8dkV+dVIWpGcM7iB0WL7/9nIDXcxpMYmE
	 iuF9AMcQgQYvAlaqnYIES1xjSZCig3mwzmcRUjx+Fm0NESGQhREeCn6w7fyWRz/V8aok8
	 +jBf9KvY2HryOfiE51ECsaTeeJzbkCtQ6mq5PVC7ZBKBUN8PFJye7ilN74O1MQoCBxuFq
	 dEcL+LWBe35jvVoqCAk5+yYehk8kuFQKOzK8Ij90d2Ld5w3AtDmJC6lWiOUP+NdC/mTl/
	 X3pUKLb3mHCoCZ/Bkad5ICfls4jLwa2siTaHT2XLAPYO+rxGm9Kxq777mR2BC9RXEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160529;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RmpUJVx0YReYdUyAwuifWCn8tJ1V3dPlxIIX+fbncrY=;
	b=mjD8kn7PHitiiU/WHCoYUW1QugcD7OElq8txti9EYErJ2zfzjg/bNBgasbx+1mgShw/b
	 a7A6sArvkptpTSfM3S7gx++GDzWXjr3U/epC8b+7PILLDI5St4ct/pe5Gi/l8zNE4FBAk
	 FvL5336oGnTTaGz4w8x+ZU42/A9o5g6agUbxlpOCzNHnSkYvvYMAD4bGAZkXKkffXXzGX
	 Gt8IXGyBIbFRTLQU8LcCEBELyE0soeIO37BS6yMt/GrrUFhokW08pFc9bIr56ca0MN7L4
	 BUctDpXu5hM3jzZtU3faVv081vGqSPhTijnd/I85x1FKQUC0bHITtdx+Culzy9Gi2Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CfMZoNw7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oSiBqrF1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD78C606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 21:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD78C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CfMZoNw7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oSiBqrF1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796160528;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RmpUJVx0YReYdUyAwuifWCn8tJ1V3dPlxIIX+fbncrY=;
	b=CfMZoNw7D+cVEpvvKE51NNxOPEwk0/vrWo3Rqq6JueKbaUzRoy87Wr/lYZ72MFYhyWtsJC
	u7YCr3oXXgHfryLjzhx8JO+DE2ta6vvdKAHTZ3VK/1X9j2RsRpzHMT09ytunNGQJ7wdFXR
	Q5gDLJxJkg3opKV3ATx+JA1V4wioNUU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-53-fwN17zB1MYWrfxf5041lPw-1; Tue, 1 Dec 2026 21:28:45 +0000
X-MC-Unique: fwN17zB1MYWrfxf5041lPw-1
X-Mimecast-MFC-AGG-ID: fwN17zB1MYWrfxf5041lPw_1796160525
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so76470715e9.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796160524; x=1796765324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RmpUJVx0YReYdUyAwuifWCn8tJ1V3dPlxIIX+fbncrY=;
        b=oSiBqrF1MyJ3GVgAEcE4cQTcAm5BzGqIF+iDV5rKt5v2QMSk0CzZ6Q9NXR8fmDYye3
         iED0GegKUH1UqVOrBxpNhM7iSkmnEU2lv1ibni+gX8r8qOjVo5hBnlm8Z99VWlZ/+TqM
         d1DqfMoodw5LJB4EyzUsul2A4bIalLwNAnDoZMZWtQ7l/QvKAUcQ6zON/8xB1iEL7X4K
         bwwWKg0DNUDrt5W+rV74Ez8jz0A8rbirMo//iAsyHjJz1r722wWHWZdYRAoDzxBHIWpN
         pbajK4dUAXlb69gAYtRxPO9Dvnmp/V9qdbZNZGoo1S9I/lc9ZnWAuGVTiEpn97uBLXhA
         KbXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160524; x=1796765324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RmpUJVx0YReYdUyAwuifWCn8tJ1V3dPlxIIX+fbncrY=;
        b=CyOKqnZ1GgGErmAdyjO1RUTLKOynQWEm9KhM9OCcx9re+kPJLxORkC7VxPKpIzfvpB
         VvXSocksl/PoCIYOlORvQ4AmNX1H2qvdACM2NCJJ6Lauio8UTM2H99Nz8Bwk1lXruOmJ
         PxrIICF0tjQ4CA7bURjBxXXmdvtnaT4d1xFWK8m49iSvRQ2sxCvc6BISXiAOSJ1B7lCq
         pb/5Lck2MN7QOs+D7mr8Mjq2Z9uS32Smbi56fW59OpMr8ZlOwHAZoozgVOQCD+gbG8s9
         lhaUX5H86LHbaO3s9Et2zlRb9nXjQIvJXkw6dxK6qyR5NFHttkUpDzOFoXP/oRaSXdRj
         yoGg==
X-Forwarded-Encrypted: i=1; AL+hErGdbRk22eOR71H/liCFh4hRVQqOJLpdG5WrjUFiAs/BtHHIx/uSM3hJAsgRNj4IoqyW6njWGSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kUCEIPFtUp79PX/jTrWIrfDjkA5n/8pb0eblX8nfM6w6AerPC
	LsCoPrp0BYvpm7Wa15gw8XKj+G5Qd+6LBe1y06z/gRn7IF8rUto5D7YVYJkyT4t4gN7V3OTIg6X
	8GvESr95Gvt37VdbLky1+wscOkVblFmQcYfra8RVaVaVDUJ7cklBwPGFLCQ==
X-Gm-Gg: AZFdTZd+GIOGHXE1egISBrX0UfexchmWVUjVNXspaY8+P5jSCLwQqPDR9uhEHguCY9K
	qGsGpVzGB2fVX69QITKoTXS2PAZSj7s4U/aU8RCgNT7J51VaFtru7geAbKD+zx9Li8MwuSlZNXP
	1bElGKtnc37R9XzmN4HIjo5yiDjtTfPUYjwO5bfLNEnUiLJ09T5zFQf2gOLxD8/9iwj9d9x+28i
	q6Yjnx8ZJKRf/0nbT4lk+PD/ZGC4CtU5BxkXtk5xdwh7fnmTzlrudp8dpa7skT7Z7QcfwiqSQyB
	LLdB+HCetqWfoTx7kPGJn898o0ZgP6xziTzIdSgLAF8bzS71kYEQirFJmnngM8+nfzHqzZJ4CCO
	4HU6zoSXOJqal4TPjR/AfsQ8smyYr3vtEDHkPhF6oAQRKglASaLGiQqpPNJDeuUGA1swb+rHFFb
	tUEPEh2ofIa0GbqYZ9oR0ymoNulD7zUAtHgPL0/UnAqyc=
X-Received: by 2002:a05:600c:5395:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bb8880ca2fmr749026825e9.20.1796160524568;
        Tue, 01 Dec 2026 13:28:44 -0800 (PST)
X-Received: by 2002:a05:600c:5395:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bb8880ca2fmr749026685e9.20.1796160524163;
        Tue, 01 Dec 2026 13:28:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm638899055e9.0.2026.12.01.13.28.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:28:43 -0800 (PST)
Message-ID: <eb393b07-f5a4-4c75-8069-0f1729c3d511@redhat.com>
Date: Tue, 1 Dec 2026 22:28:42 +0100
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
Subject: Re: [PATCH net v2] udp: gro: do not match tunnel-processed and plain
 packets
To: Aviral Srivastava <aviralyash27@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org, stable@vger.kernel.org
References: <20261124013823.96835-1-aviralyash27@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124013823.96835-1-aviralyash27@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 02:38, Aviral Srivastava wrote:
> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index b77ae2f00c62..a9368a6abde2 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -723,6 +723,19 @@ static struct sk_buff *udp_gro_receive_segment(struct list_head *head,
>   		if (!NAPI_GRO_CB(p)->same_flow)
>   			continue;
>   
> +		/* encap_mark is set here only if an inner network header
> +		 * was parsed (UDP tunnels, IPIP, SIT, GRE, also when carried
> +		 * over FOU/GUE). udp_hdr() then points at the inner L4
> +		 * header and the network offsets describe the inner packet.
> +		 * FOU/GUE carrying an L4 protocol directly clear it and
> +		 * leave udp_hdr() at the outer UDP header, as for plain UDP.
> +		 * Never match packets across the two cases.

The above comment is way too verbose. Please condense it in at most a single
line.

/P
