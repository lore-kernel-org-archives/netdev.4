Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117255;
	b=eDgmmLFValBjxoJKam+sPTANHV2WD3fZqdUQmF1uZYjULXkpHT3sVs1yq1ZC4fALi6PP
	 GKwBfHOEnU5PU8FBEvfuF7f27lq3va02iZlFcjgcyOOkuAQkivJgou3IhB7bXqiyRh93Y
	 HcauwyLYHNdBHWycNkXYMU5URkTZPQbCEcmyYCsM+hvEdbppzttag6U5hQA2OCOu/G9Wf
	 F1/yX/CQoJKXZIB0Pqp0l5x6TiYHqIYtdDPrcA+ENH5JCOhaJUfckmHjRfp6+jtTa6x+0
	 8DvMZh/E1qfA6mpExNJ86cmIQVkx6HqkO4PTtMnge4fCXm+4YPUHx2YR7RBe89JZkHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117255;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qQ3B5fXVzzmpRUkc2mVPlgvRmxPmdzs8+ws5XKj02Iw=;
	b=ALItHJ/IzDKaPoh4Q8+HWw9Jz/SL7Lrr3LupoADjk61zDPRI8G8el06c3pXu6mhSJ/me
	 mt2E1boDEPXCIf/c3jjq3O6L7nLEs8s9xAwZ2NdKND4nCipq1rl5nffZ1s9lCiBQNoT5b
	 4gQNhvWOReYGNHipBRu3l0fICZ68KEgxp22Jq0wx5QhtWgJ6q8nCNrmo7TTQXXv2b+j50
	 5M3x8qpx8QyzeFUxB6zqJgiB2ImI+Gidov75VULbLTXUo5hx27oJJ3zWXRvUGG20NAlGb
	 IisifLQ3dx+geJQ0hPQJjFx4TnZ00STpWaOs+99zRNRZau136DxUPPqV4ufnTaZURAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ehngUeQ4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hfUf+bxD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ABF606A684
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 09:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93ABF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ehngUeQ4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hfUf+bxD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796117254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qQ3B5fXVzzmpRUkc2mVPlgvRmxPmdzs8+ws5XKj02Iw=;
	b=ehngUeQ4gX4HRsd15ATz3ZkBPhvNl+4WAEtKbN8Y+BEX6Cx4zD9rRGeI7gvsjJIV3nzd2g
	lGrUcd+4lSa5i/pMBizn2WJGW9+lvlSxE2np2a+zN2Hruev1TbOiaZcLaoZMvMorKtqwHr
	WhE6XUOqRYUcmkVuRv2xi7KS3nsuAgE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-232-Em0MReiPPa6n-IleTaugog-1; Tue, 1 Dec 2026 09:27:31 +0000
X-MC-Unique: Em0MReiPPa6n-IleTaugog-1
X-Mimecast-MFC-AGG-ID: Em0MReiPPa6n-IleTaugog_1796117250
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso1970400f8f.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 01:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796117250; x=1796722050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQ3B5fXVzzmpRUkc2mVPlgvRmxPmdzs8+ws5XKj02Iw=;
        b=hfUf+bxDBxf2m+E+hsIiFJfxwv/pW3jsYn7CQkm+nSSRkl/1wTE35Nd99j1kQqsg2t
         GyRh3AbGVJE5Xx/4e1MVa50V3nRX/tYoTd+v9EpZAOiGpod8khfbjpdrneaZuB1xGfBs
         Pf/V08wpwoBNCl7nJ9RUOgXOfUQ1KN5IpSi4t8Yka0DeaeY4x3OD8DCwSWxf0NoeV+cd
         g2JY6Y8cO9ShNgzKomVkU+uVbPsoYVCmoEIcJzsBrWSYa0mgmkvze8Z9UsGJbga9gGIk
         Jw6jU4nakqN9keufcScvcBKlMc6EarEOnC6CAFdRR9fJjaiwxQ453Pn+Oq7isjZWCx3W
         CvLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117250; x=1796722050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ3B5fXVzzmpRUkc2mVPlgvRmxPmdzs8+ws5XKj02Iw=;
        b=kfAGyuqiYreo7cjnmm/rAXw7K8XkUFSR0+0tXZNax/i7ASfZ4QNk0b3BwMaXV2qyTU
         innAB7BrRAYhi43AvusNJjQwGw/h5DT3OyP+VcW3oEBVPhuAFfNBkaTZ9V+d0F30tBwV
         rtmh0VVDV/UyNBj8mpHkH8iugSTmxI3ANKzMkG7Kr13tBKSUkRXgeL/x7lVcCL/3MlTa
         qAIO2dfpj7QRmNI//cmWYwv9Mts/mjZXawnuGT0auWe9/nPqZWVeUG03WvWY2fmNQjvi
         RW+qiA0BmwKwy9H32hjZJYubg8KsIbUlCgCbx/Ewphdl1y04jQSC18MiBYEvRkgTcNNa
         uq3Q==
X-Forwarded-Encrypted: i=1; AL+hErGMRyQt2ibW1wTgLtoNChGDN3SvN05EKCo00jMNZSA7dDfELGZNbDThfSIRzh1qRE5zkE/PZWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/Hx+ZyYEP3maFFx8fUbT2KH71HdMfMX83UNWvlIK7pJAdpnox
	ecmdfJbtsv5zSBaJJDG5lfyLuyTsR6GiBlLgv6yd/ocdTnhGto40tibxMAPO6ygarSyffKXxDRk
	izrLVcZl/bLdvYgI8EdC7aUgoveVGlqODh7STNg4AKVFjXF1N8y0ljVT6Jg==
X-Gm-Gg: AZFdTZcqBY3mCxpTtuaQdHk96VcFtBTynw0hu55UHmUAVbVN3MfhI7mGg/rgmw+ZtOt
	BZs+gVxe8MPfscS6XtA8qAFEAm64FpN9L6WRM7TF9HiqzkNXbIl6gcq/6kfQuaDlTb1NULZdq3q
	u0VSrNL+SQOGpN6Sl2gSNRyZivtDQFObeBHxobBfNVJTJ8rX1mFTsqSupk9Upldi6QEA8fvHQsV
	dOm9FH5nNzfdevgotiZLZO8r3qemtr7Ue4CT6BC1QOnYLqouFL12hM0hi5Bz/UuHdmYKmU7kdJI
	M6CHJZE5mUkgAWu9WgnZNtUqG4n+uiL84WtA3EJJxrJws+MKBIKbpm5gdMx9BX8fihiwoSQT+SW
	ChBAaZm+1iJX5xOhY/ta787XWchHSbX2r0VwYgX7dHGkIVoIiJ0KIG2Zbo0Olh48ZQGUOWdFaXo
	v9G598JQlldgASgkYeyTCHAV2woEdyg7lRPcY8GwbIiis=
X-Received: by 2002:a05:6000:2303:b0:4c6:5d10:b9d7 with SMTP id ffacd0b85a97d-4c65d10bdf3mr11876043f8f.53.1796117250457;
        Tue, 01 Dec 2026 01:27:30 -0800 (PST)
X-Received: by 2002:a05:6000:2303:b0:4c6:5d10:b9d7 with SMTP id ffacd0b85a97d-4c65d10bdf3mr11876012f8f.53.1796117250028;
        Tue, 01 Dec 2026 01:27:30 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm69104910f8f.1.2026.12.01.01.27.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:27:29 -0800 (PST)
Message-ID: <f62f354b-7b85-40b0-90dc-19154968d77d@redhat.com>
Date: Tue, 1 Dec 2026 10:27:28 +0100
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
Subject: Re: [PATCH net v3 1/2] netfilter: nf_dup: do not duplicate packets
 from br_netfilter
To: willemb@google.com, Florian Westphal <fw@strlen.de>,
 netdev-bot+sashiko@kernel.org
Cc: theodorlarionov@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, pablo@netfilter.org, phil@nwl.cc,
 netdev@vger.kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org
References: <20261124163358.755345-2-theodorlarionov@gmail.com>
 <179567851468.3135.1445286719198754408@kernel.org>
 <awfkH91UCnwcR2xO@strlen.de> <willemb.2881d880b8add@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <willemb.2881d880b8add@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 03:25, willemb@google.com wrote:
> Florian Westphal wrote:
>> netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org> wrote:
>> > [Severity: Medium]
>> > Does this turn off TEE and nft dup completely for any packet that has
>> > passed through br_netfilter?
>> >
>> > The check runs on the original skb before pskb_copy(). With
>> > bridge-nf-call-iptables or bridge-nf-call-ip6tables enabled, a rule like
>> > this one no longer sends any copy:
>> >
>> >   iptables -t mangle -A PREROUTING -m physdev --physdev-in X \
>> >            -j TEE --gateway G
> 
>> AI is right BUT I think this 'breakage' is good.
>> We should absolutely start to break these use cases, little by little.
> 
> But should we do this in patches with Cc: stable?
> 
>> I intend to remove nfqueue support for br_netfilter, for instance.
>> I hope we can remove the entire br_netfilter module by summer 2027.

I agree WRT the stable concern. Also patch 2/2 looks 'delicate'/potentially
dangerous.
What about targeting 'net-next' (no stable)?

/P
