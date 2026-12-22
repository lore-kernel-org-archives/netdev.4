Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948930;
	b=kQEakAbv8R5OwIFX7BOshXzRO0GumlHz1r6fd/s39uW9eDMDoWAI7BbagblmjPIz1tFd
	 PLrTEv4/enwNtq6Wv4Dnu0WgzcayQUiZ8nlhC61wjeMZJdC7LKg3IBADYyXH/VR2dF/Eu
	 IhbVjGfPLsJr+4AD/9CcLzVIdlDMCEf7fhMyujKurpNYPdGiivMc4niv0kL4gQ8TUneVV
	 a6P+uwXfCb5qJ4wOJ0Uoagpe0XPMyq94UjZVtHIQB/ddDv6pOx7crw4W/uRvWn9LdJUgX
	 CFCeSvOuA8eSuYnnWtVjVjrwG6UGz2jRIafPG9nEbwo88Ir8OdB1BHwuBmSrBpQaGdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948930;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
	b=mKWVoYQy91n4AywkNcIucUeJAMm/7GoGSQKJ9p1CYZk16xYMcfdPQleh9R5HWYXGS3ZX
	 d4dYioW3ED4PDzxOJUvegOy/qLA2klIeXpa/P1qVHPeaUUk0YfyKpdBvggDyPpmZ12eBu
	 ulTUbf5La8/loCdHj5G6WQYbrcBqKff4xU716NLhQlssXsob93UgqZGDB0aYO0p6No5qJ
	 DZ/nwcxL6ZWHzGobUQf8PNTb3C/EjRlyMq7hCQSLP9gYIPhilE5zl67+8ADfENj+TE881
	 p3zO3V3FfK9DylnwxMV+iv8+kpkXAJcaS4aVRNFXlTIw3wY8DW3sjKS4nhsWFLMoUug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jQwPLSjv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Aqvjl6y2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE16606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jQwPLSjv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Aqvjl6y2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797948928;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
	b=jQwPLSjvKQPIHxNr6U7J21hxrHf80zE7p8z2tbLynr/wt4UHE2v5KbDZ2YPuf9bjrJRV9E
	aZE7ogwaFeR3AarM5Q+25oBroeZhNtXj8BdZakU4Q0PZta2PgCDaCypWvG5NiQrCm17BH0
	cOTH/u9nikpXp/Qx9OiWymTQ7LDNbGc=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-577-Wr-TB2K_ND6_18hQ1LJ28Q-1; Tue, 22 Dec 2026 14:15:27 +0000
X-MC-Unique: Wr-TB2K_ND6_18hQ1LJ28Q-1
X-Mimecast-MFC-AGG-ID: Wr-TB2K_ND6_18hQ1LJ28Q_1797948926
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bdc05dbf05so6584805e9.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797948926; x=1798553726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
        b=Aqvjl6y29DSZNbFx3HmaP8+jx5+jvFT7HsSows2ObyM5AAG85Gl1wuaXCR21dJTR0D
         uYgBLQCC5A8zgGJdLhrMvDxtIDRWRE84zGayyvCrT4aprjMOz+nPdO9o+HgfGSgUsjv9
         SgxBXPlVpwqev0EvME45oFTqu0caB1BQwiiam4yfAGn0Pr54wdINhmdXjIhbbZePKPar
         4wMoQuhGJeeDTQ9j+iq/iWVxL+bhU4Hw3ijoX1Oq4+wNOvWclELDEyL8EeRBhmrcnxGj
         WB3ghOxTuDCwz3NZPH5dBrN0OIuh+Y07KBtptktSxjVgQ1Rq90K+oB9gfDWW7ZKFzysW
         HdLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948926; x=1798553726;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
        b=DWSGhw6WoFsukCWCCvrgbdwAMIz/rbfQHULIfVWlKYhhSzgF90kNeLlWMkHDSjkzcB
         wA4t4DCMNR4Z4hHqb1Kokwq3tlc4TPwB5VsTHjsmdl7NGuSXrq6VfThfABB3aRtTt4WK
         a16g5GACYS+/DVWf4v0eNjRaA879lF024QrIJSI1TFa2EeTYZgmD2fZJpibZkiVWX/hC
         Of0EN5RY49YtjfXIMwIYDhW4HFwZea57AISKpWac4HnGPKMybbard5schnv8Jlwyz2Oh
         Z32T2+C10e1rgglm6iijYumOrylQKz2lxi1eWZRj4L0IxPzWSCXy95U3kIJ1aO/H9bIB
         HH+A==
X-Forwarded-Encrypted: i=1; AL+hErFTrAiEfj7MkBR4UvALWhuus6H4dKXnCPwEOpaA7LlYrlWIOv4dEEjyItPVToRGG5cjWrjohFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxZOzJD2oqB8K6XWDwMWHnmYCIJR+THQG4bIA0BUhKA8CFeUdw
	iPrO2YZF0pS5WxO6E9pI/7MXiCnpPKhREdw5RnTBCbPbC1b4hE3SMTjs5Q7gN5GSp+mjsNa6DYI
	W5QoGXvlF/54J59TewUhcUPHOaOpRQ2+VE9b00Nrl3Y9J6u+UXVWO6aYLsw==
X-Gm-Gg: AZFdTZfgvi7igkpldg3O+1emGPrfD53AxsQ3vWr0+ZJcSAzaIZHP6zc2F0QJFqTDH8O
	ihf/XtDIGR8+SoprVpp0uko3Ue+PCxSL6WsoFjWxo6i4vua3O60StEPRu5hOwUhyi9pEtIswE5T
	6NXyBx2LGL577J/V/SON22rDNPVYBBMyjsAB6jL+KR7zXyVTz65b5KD+Y/4CXyGBlrWya8zykda
	QJFL39DUhHdL30VfnSVqvxX8W803EQUJvP9iG4rIuAUcQDK/iXh3pUpuXqU/kS9AEG1KLTAXzNn
	slXopIV5JgITqcM9ndy7ueorxh5kK8Hh+t/SMdK8NuYRa5lWZLSIShQbghOXiIugUcKxMNUSDEk
	8Ghdi6Wu26FFCI4JSQsNFmWLoe9BbxGi4oNoc1DVPH0E6tW/O0/xDniqR78rrl3lxJDFQ49DPch
	hvcWIMII6X4XQvBL7iLcHCTisAYeWOoIqxd1UQtzBpvGJZ/ReYPcveZuk=
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr42279475e9.29.1797948925855;
        Tue, 22 Dec 2026 06:15:25 -0800 (PST)
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr42278885e9.29.1797948925479;
        Tue, 22 Dec 2026 06:15:25 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm272648085e9.15.2026.12.22.06.15.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:15:24 -0800 (PST)
Message-ID: <ec046c91-279b-410c-8bdc-1a08869fea38@redhat.com>
Date: Tue, 22 Dec 2026 15:15:22 +0100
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
Subject: Re: [PATCH net v8 2/3] net: openvswitch: do not record user features
 when the change fails
To: Minxi Hou <houminxi@gmail.com>, netdev@vger.kernel.org
Cc: aconole@ovn.org, davem@davemloft.net, dev@openvswitch.org,
 echaudron@ovn.org, edumazet@kernel.org, horms@kernel.org,
 i.maximets@ovn.org, i.maximets@redhat.com, jesse@nicira.com,
 jhs@mojatatu.com, kuba@kernel.org, linux-kselftest@vger.kernel.org,
 matttbe@kernel.org, paulb@nvidia.com, shuah@kernel.org,
 stable@vger.kernel.org, tgraf@suug.ch, willemb@google.com,
 zoltan.kiss@citrix.com
References: <20261216104013.2701388-1-houminxi@gmail.com>
 <20261216104013.2701388-3-houminxi@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261216104013.2701388-3-houminxi@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 11:40, Minxi Hou wrote:
> ovs_dp_change() records user features before updating per-cpu upcall
> port IDs. An empty per-cpu-pids attribute makes that update fail with
> -EINVAL, leaving the features recorded without taking the
> TC_RECIRC_SHARING reference.
> 
> Record the features after the fallible update, and use one setter to
> keep the recirc bit and its reference in sync.
> 
> Reported-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> Link: https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/
> Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain miss only when needed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minxi Hou <houminxi@gmail.com>
> ---
> v8: Shorten the commit message and the setter and teardown comments
> (Aaron Conole).
> 
>   net/openvswitch/datapath.c | 49 ++++++++++++++++++++++++++++----------
>   net/openvswitch/datapath.h |  4 +++-
>   2 files changed, 39 insertions(+), 14 deletions(-)
> 
> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index 960d97c71fc3..944cd31ae273 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -1710,6 +1710,33 @@ static struct datapath *lookup_datapath(struct net *net,
>   	return dp ? dp : ERR_PTR(-ENODEV);
>   }
>   
> +/* Called with ovs_mutex.
> + *
> + * Keep the %OVS_DP_F_TC_RECIRC_SHARING bit and the tc skb extension
> + * reference in sync. WRITE_ONCE() because the packet path reads the field
> + * without the lock, and READ_ONCE() for the same reason.
> + */
> +static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
> +{
> +	u32 previous = READ_ONCE(dp->user_features);

There is some confusion that need to be cleared above.

dp->user_features is always written under the ovs lock and can be read
both outside and inside such lock.

The write operation needs a WRITE_ONCE(), but only the read operation
outside the lock need the READ_ONCE() annotation. I.e. above is not needed.

I _think_ it would be cleaner to fix the _ONCE() annotation in a
separate patch.

> +	bool was = previous & OVS_DP_F_TC_RECIRC_SHARING;
> +	bool now = features & OVS_DP_F_TC_RECIRC_SHARING;

Also please respect the reverse christmas tree above.

> +
> +	WRITE_ONCE(dp->user_features, features);
> +
> +	if (now && !was)
> +		tc_skb_ext_tc_enable();
> +	else if (!now && was)
> +		tc_skb_ext_tc_disable();
> +}
> +
> +static void ovs_dp_clear_recirc_sharing(struct datapath *dp)
> +{
> +	u32 features = READ_ONCE(dp->user_features);

For the reason mentioned above, READ_ONCE() is not needed here.

/P
