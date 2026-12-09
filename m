Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815277;
	b=agqksBUQfguxLa4iCm7g+hvC/sKE8lRJQDfvY1PXhEImM6Z0skgGk+Q8mpSiheDlBwBM
	 TW2W7nFpA8buYqgtzocyGQnQIHMHfZijzNkRbkIArHg6cQrxK2yAKgX2YWQuGZducAmNU
	 Tg2TWP7Sa+BO6h/+vGRgKfNuz6sSLNA5dfR/s185SPl79XhY7RCTAijvocbixG9Yx+3Sd
	 KndO/Efwhc9825qqSqCWAdVsEjQzzcN8XV8oWIKNLTtbowgpmqF4m6JXEZeDG1Ao4Defu
	 0+GyMhdpjxxLsYnrG6BAlxPn+yKokgqVmYSxcvcgHWQJ+MLlOB8JeSiBi25a1fNgTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815277;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kl6IBTsWuJTH5VGviLqunvUnqd2wvYVbHwGpT1TnZls=;
	b=XjC1Ms5RYxC6xMuETt61nd8viZa5j2gbNUCPh8MRpIYhrqHlCf/JrC5v6Ge9bIXF77eQ
	 j/EbIneQEljpXnm+iE6d74CoSkPeyD3NWZl9SOnYfCj6vi3W2n6la0pmhdlNJdk4Cda6Q
	 gFZHdRU5LB2yaZSp1yizqc24iYkjyCU/OVmUyqqQUAyp1gf0pYAI0YBG/B0uqsyAPUJfQ
	 kTHbPxPFRMnq5f7keJd8KXTrKjm0l1TaEpNNqLsVwOhyNFPyPKOObivyzQUqKlQaz2bA6
	 CI/56S/y03394swwbVMUH5GQMOaBODIzODk9l2biOZESIRAS1ZiitP32bf1L4C0Czww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MTFOxb2p;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XrghOtx4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95292606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95292606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MTFOxb2p;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XrghOtx4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kl6IBTsWuJTH5VGviLqunvUnqd2wvYVbHwGpT1TnZls=;
	b=MTFOxb2plt1A9CC368pH8z1D7HG6EH8A8KcyV8oD6DbfFDFzJUpn51gEipzT1tAOBWU957
	+Tp5cWMPaK2Y0yzbHixqwGUwbpz7ctaKmhUMfqe0CgFKxaQvC3Z/TGq4MK5VEnwp1O9Urb
	ZrNWXYPOAOtBAA/KSile2onlvvipmSc=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-636-denGXFqaNsCeIi9kid9YXw-1; Wed, 9 Dec 2026 11:21:11 +0000
X-MC-Unique: denGXFqaNsCeIi9kid9YXw-1
X-Mimecast-MFC-AGG-ID: denGXFqaNsCeIi9kid9YXw_1796815271
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4db89ee9994so533992f8f.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796815270; x=1797420070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kl6IBTsWuJTH5VGviLqunvUnqd2wvYVbHwGpT1TnZls=;
        b=XrghOtx4G3AveaO4P4iajNy3L7hg2CnU08ObHfdfE5Ns1Ic4zg2jRs9wkoBUfS4S3b
         kQBU8E8qbaJ2Zil7a92Ab01vSb+xSnmTpBfNMJctddbNe5/MutCc51VqTHLwEYb6r1Hu
         X9jUtzBQr+pPKzboH6EWfyO2eB9WfrfqmBdi3CfsmYVdOcxmXTvTLa8/1yP63216Hy1m
         JLRFlMqznE/ha6aRZKka7YJPQ5xjFgwoJjEA/CKUQ/XYngSa+/6Mx0ErEFDqdWA1JPnC
         /otR+1OI4NRceLUGCDE+B3JQ43NIAkC81WqxFAt2cc7hXburx+6fkb2Z+puAuL1ijxh7
         2sSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815270; x=1797420070;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kl6IBTsWuJTH5VGviLqunvUnqd2wvYVbHwGpT1TnZls=;
        b=TQ47tQRYGDZYrRQUQSuOnBjlrOOdsa7MLoWllk7EKeKVLNPB2Ngy9hp6OWjbd2f/4Z
         p3aXIBABWYT8UM6UmikkoAKeiT+Tyn9O3n0IyMaEaKygE/UZJES5j9C5LNJKN0Q8iVQ6
         SnAA1jjiEEuPHK9aG9eIjwJiguYre+tDntfeJJ3NBfAMANGuLGVTxLIt6SOKN1eBwyZs
         xH4iKnIEgH7dAQduFMV7yaw+5pYUDA6entuMLE9nmILC7lyYKrSvnzdA2RNM1QDAfM0w
         A7udTVD6vbIchBLbPJvk6S77PhaAQSkL5RgRahEXZjyWfjtAGNl+gm6xZgPrQffFro6Z
         tlqQ==
X-Forwarded-Encrypted: i=1; AL+hErG6q3NWEgr1xG3QTzZWZn06J/c8YyWiEpdGiMGrBHj3/cY7SM0AehNjggA5AtbSai46VdpG1zo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC4JP6S1p4afUil3S7hFwXhR2OkydtVkMwhD8uo4OLaH1X5E40
	hfCcRfBYJkcJJFlWkpSHMAzCRZTdh+leRx08TZIqsotEZPSOniPpYWfIiZY2KQIsPnHA7RbApL3
	nSuvqJVtVa5jgsGReaH0ZBj/jyhYwOVk9KOW4ZzuJET4cn6CWWXP7wOTlBw==
X-Gm-Gg: AZFdTZeotoacMS7dAWkc8LA2WVgx8wHGmHb0BMZ/k4UoZIDHT5PUd7aFn6skPN/sMSC
	cAQgysKsy8KUnzI8v5oqlhhPbt9UGbwbcl6+p9ePM1reF4MN7gIthG6vXIWyFm33PmzsHt5HE88
	Czq+Ougrf0E8fLJWFXU6vgPlLozP8mD5WTII2MRwDHfk3H6B+PWMYLvCU/ujYvR7tqW4fRne+Go
	rAJdw/uLwuejpf79+3D4V5B1LRtTL6z2LsercWs+whdQQeWMsplFwCuNU4O9M1KmZQSPXBhKHkn
	pvk2b5zWCXV4qx2WpOLJI3sMTLHsvZO8fLKsDN1vQp6tNeay0T6IxUkVEzCZs4TSvD876yLpou0
	flTnizLP/CYzruZvYm3KeEdPjQDFTL0w+ZeqEY2BI+tOX/riYWsoZPEKNT/MFtDNwPZTluCaLvs
	BuEpMVojHos828whzy3gF6EsLg0jXzp2vzZ44LmCMAunE=
X-Received: by 2002:a5d:594a:0:b0:4ae:43e9:da61 with SMTP id ffacd0b85a97d-4e040bf75bamr2745173f8f.4.1796815270574;
        Wed, 09 Dec 2026 03:21:10 -0800 (PST)
X-Received: by 2002:a5d:594a:0:b0:4ae:43e9:da61 with SMTP id ffacd0b85a97d-4e040bf75bamr2745129f8f.4.1796815270001;
        Wed, 09 Dec 2026 03:21:10 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b8bsm5740482f8f.9.2026.12.09.03.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:21:09 -0800 (PST)
Message-ID: <76fd599d-ba31-4a65-9e25-81ea53fd4e55@redhat.com>
Date: Wed, 9 Dec 2026 12:21:08 +0100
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
Subject: Re: [PATCH net] net/mlx5e: Fix shared buffer size underflow
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, willemb@google.com,
 alazar@nvidia.com, eedmunds@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, msanalla@nvidia.com, mbloch@nvidia.com,
 moshe@nvidia.com, saeedm@nvidia.com
References: <20261202131331.3445566-1-tariqt@nvidia.com>
 <179630377858.3146.2768042714544546840@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179630377858.3146.2768042714544546840@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/3/26 14:16, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] The commit message says the request is refused "before any
>    register write".
> 
> --
> 
> net/mlx5e: Fix shared buffer size underflow
> 
> This commit adds a check to port_update_shared_buffer() that rejects a
> request when the new headroom is larger than the current headroom plus
> the lossy egress and lossless ingress pools. Without the check, the u32
> shared_buffer_size wraps and the wrapped split is written to SBPR.
> 
>> Refuse such a request before any register write.
> 
> Does this hold when one DCB_ATTR_DCB_BUFFER request changes both the
> prio-to-buffer mapping and the buffer sizes? More detail is inline
> below.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>> index 4720523813b97..622ea8d9b12a5 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>> @@ -264,7 +264,7 @@ static int port_update_shared_buffer(struct mlx5_core_dev *mdev,
>>   			    lossless_ipool.size;
>>   	shared_buffer_size = total_buffer_size - new_headroom_size;
>>   
>> -	if (shared_buffer_size < 4) {
>> +	if (new_headroom_size > total_buffer_size || shared_buffer_size < 4) {
> 
> [Severity: Medium]
> Can a request rejected here leave SBCM already reprogrammed?
> 
> mlx5e_dcbnl_setbuffer() sets both MLX5E_PORT_BUFFER_PRIO2BUFFER and
> MLX5E_PORT_BUFFER_SIZE in changed when both arrays differ from the
> current config. It then calls mlx5e_port_manual_buffer_config() once.
> In that function the PRIO2BUFFER block runs first:
> 
> mlx5e_port_manual_buffer_config() {
>      ...
> 	if (change & MLX5E_PORT_BUFFER_PRIO2BUFFER) {
> 		...
> 		err = update_buffer_lossy(priv->mdev, max_mtu, curr_pfc_en, prio2buffer, xoff,
> 					  port_buff_cell_sz, &port_buffer, &update_buffer);
>      ...
> }
> 
> If the remap flips the lossy bit on any buffer, update_buffer_lossy()
> writes the pool config right away:
> 
> update_buffer_lossy() {
>      ...
> 	if (changed) {
> 		...
> 		err = port_update_pool_cfg(mdev, port_buffer);
>      ...
> }
> 
> When sbcam_reg is supported, port_update_pool_cfg() writes SBCM for all
> MLX5E_MAX_NETWORK_BUFFER buffers through mlx5e_port_set_sbcm(). It uses
> the new lossy bits and the old sizes.
> 
> Next, the SIZE block passes the coarser spare_buffer_size check. Then
> port_set_buffer()->port_update_shared_buffer() reaches the new condition
> and returns -EINVAL. PBMC is never written, and
> mlx5e_port_manual_buffer_config() returns before it gets here:
> 
> 	if (update_prio2buffer)
> 		err = mlx5e_port_set_priority2buffer(priv->mdev, prio2buffer);
> 
> The device is then left with SBCM pool bindings for the new
> lossy/lossless layout. PBMC still has the old lossy bits and sizes, and
> PPTB still has the old prio2buffer mapping. Nothing rolls SBCM back,
> and user space only sees -EINVAL.
> 
> This can be reached with mlnx_qos using both --prio2buffer and
> --buffer_size, as long as the remap flips a lossy bit and the requested
> headroom passes the PBMC spare check but is larger than the current
> headroom plus both pools.
> 
> The missing rollback is older than this patch, since the existing
> spare_buffer_size reject behaves the same way. However, the commit
> message says the request is refused before any register write.
> 
> Should the shared buffer admission check move ahead of
> update_buffer_lossy() in mlx5e_port_manual_buffer_config()? If not,
> could the commit message be reworded so it doesn't make that claim?
Tariq, could you please TAL here and confirm this is really net material?
(i.e. real regression impacting users)

Thanks,

Paolo
