Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062217;
	b=LT/iVtry8sS+5M4ifGv1XBV/MPwOqKYnN5CVNLD3G2LHN9qg/30gLEj9AdYsUTbCzs1s
	 G/jYal+L3jVIlHe3VWQmFJPDNzy5Iq16I0GnNJkKtzXc+C04wnHF9lyPOXOsh0UREUJI8
	 Ezes7bK+owf+ybLW1kaAl0SsdGz2CU1euyW+rE7a4I+qg3+xyTiZddJpl+cxTgMZCzd85
	 KdAnQEXhb7OXSOIg3KExE0EYU2qafLRBO7aEbHU9bq+O04TLx7Cntggg1PS899h/hFkRs
	 HMEx4E+7iWmT+hYmiunqMMbpWEcHZx5SRtuzMggzcB9HJc2p3OZQKOCLsvVpENOMOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062217;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Go5yu7pYPkv1OF0elac/5siCEnQad3DwUJYohvG3/Xk=;
	b=MtzvdK4adj9mQT3iawpNLdrROhnY1PeWGPe4558vnsAzKcMFas3v+Co2jmW2NILWalu+
	 qJP4/NIUa/EW0TiQMJfpFrwI8rO687oCx9IYHhuZiEEcVPVkdpJHgt0OKsf0eOPeqXtRs
	 neVJKc1UoKWuprfTfkwUKWkAvI6lpK7pk7by6A4qX/jK6Q8X0BRIA2IfcE0MhWS/k2RUm
	 m+5hGVfBWZioYGeYSTMPYErpEn+9SbY1P+yMb3lsg2LbD7ILcAftBC4zwhXV91wNZRkC3
	 WHH8c33+Ejtq8rAwVoKLP/XI8OLtPHtguRYgQG9+fOvOt8cmR9tHNXH1nqWfL4OvPJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I5krb3Lj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="tbC/f0SU";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F84606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F84606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I5krb3Lj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tbC/f0SU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796062215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Go5yu7pYPkv1OF0elac/5siCEnQad3DwUJYohvG3/Xk=;
	b=I5krb3LjQiTdjSQG6oIxeh2y8kfJVZtI3C8Tf20mp7jBC2G9dNlYAGZm2ch0SBfB1p6Cqa
	Aa7hf3wN1WTDQMfhONMCa9O7H0y4rmIHA2BxlT+oLMSg7kkhaQLr3TNtSZl40FdS+/1y06
	qNGroj58cseJS6RNm7jOovAAxTYeA5M=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-70-t-Q5VdhBPwOBBDLrQeuzlg-1; Mon, 30 Nov 2026 18:10:13 +0000
X-MC-Unique: t-Q5VdhBPwOBBDLrQeuzlg-1
X-Mimecast-MFC-AGG-ID: t-Q5VdhBPwOBBDLrQeuzlg_1796062213
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4ab855a8c21so8458008f8f.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796062212; x=1796667012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Go5yu7pYPkv1OF0elac/5siCEnQad3DwUJYohvG3/Xk=;
        b=tbC/f0SU6Hy0MP/p0kG5ufH/QiqOyEZjQfTV4iMzOHV3Z3xLViOrckNWRZycqbJI7H
         EOd22EUEdgiYIWlzZOeQGyh+PJNwn7aidtEW/uWUZX5pT4R7ZoDMHhxnzzsF0Kj6Nf6h
         ekEO6c1884UqGdB7lkqkIDHtEWnX9XNo6Xyboki+dCiipVuQ0LDPkK+/588MRvAfp2qe
         gxnAbT60DkDeDLRgyYMG2lFgqhkc26alO6G2jwnLWD593JAqbv/hXgH2G5jAL3i0i9ed
         7FGcOYqh7nFeWQVAEJWJL7+GqR8P5kUrPDJsQ6SwkW2Cqg/yu6A9IMAyqKrMNrbugRNA
         OG+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062212; x=1796667012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Go5yu7pYPkv1OF0elac/5siCEnQad3DwUJYohvG3/Xk=;
        b=vXLepxPxb/m4NdStBVb76Vm+yfTPdGJ8AS1tIXo9P8XoCcH0ibhgkZ89IawNxXtkwd
         hriQ4p7beaYEmpXTkOhmIm45VulN3XKJBRDp8PlM0Jk4OFTsdUgEwQDRezMhTumJOzji
         Zlkh0YpzHHHRkudu+CY9g/iZx69zqXQINSK4fyaxr4LiR0AAlIAg+Z2QumApvQ9PzFpn
         PYfBq+J2q3gCTbPqJXA96rmn4QvZ3DfcYplenfkfiN1ryaCNPstkCf5BZ6bEdDbJkta8
         epuUIYl6KGoytglZuMJtS69PMxcU1XABgjDnl35vYjdVyVdGTVnoAH4LlA3aLSsAbMab
         13LQ==
X-Gm-Message-State: APuU4Z9AFaKYrCxoVOQewFCU6S4lP6HKRx9+79j5Bziu20bn1/1+8vnQ
	X5j73n1blcWh9FsVe/Tmyiip8z4/mn0v+7d6Tz40oIY1aew+EYV+8o12PVNY17jexqupL7mH1Pi
	y2W8jlYl1733ksjsUskpxi3BuJ0RqpGGrHDty7k7qVzkifgFD9EWWu2MgIw==
X-Gm-Gg: AZFdTZerIRUERqBZCiRCQ1/n8bDYAY0eRlcpMD9Pb29mPaVdxHnC621OVTmh1M5aSHp
	lMzYF5j6ssviJaTvMAn+hGSgEnj5+z8pwVB0rlGoGDOKxWjxBeZnxRb8gH5XBJQE7rF/haXcFhw
	yPhZ7Xv8RlkrGRufpmbHppnTg5e/FMdh8iV/YjgsLijP44K/znUk3fwvnp4oqlaVUmOOHLCx3CR
	Mn/HlfSGsfKEPgEuCmQcL5iXrDJv+eQ35hVoPnbute93+xOHVYaVXZ09KpIwNrvUV5Rts2AYrdg
	n1TeJMOgx0W69NQCzGHbCPdLAstAkFasfcdJRGgVabrkm0znMf9oQWl/q2uMBb3hxMRLffrAl3m
	G0Rz2qrvUUIV5KBepGe+Olb8kmxTLk78gI0s36xvsxnFv6S+RB7+HpgH/hN8ZLbQYOKeunmUEd1
	0kPnTgAmhMGF5/KcB8bGkUP420D9LXM9TVKGjvOm4cmiA2
X-Received: by 2002:a05:6000:290d:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4abaac57d04mr75523611f8f.7.1796062212599;
        Mon, 30 Nov 2026 10:10:12 -0800 (PST)
X-Received: by 2002:a05:6000:290d:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4abaac57d04mr75523556f8f.7.1796062212094;
        Mon, 30 Nov 2026 10:10:12 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm65687994f8f.1.2026.11.30.10.10.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:10:11 -0800 (PST)
Message-ID: <be6e2fd6-3bd5-4f26-8a16-91a6472e9a88@redhat.com>
Date: Mon, 30 Nov 2026 19:10:10 +0100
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
Subject: Re: [PATCH net] rxrpc: Fix overread of short key descriptions
To: Lin Ma <linma@zju.edu.cn>, David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>
Cc: netdev@vger.kernel.org, linux-afs@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261123011302.4032262-1-linma@zju.edu.cn>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261123011302.4032262-1-linma@zju.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 02:13, Lin Ma wrote:
> rxrpc_read() checks whether the key description starts with "afs@" by
> calling memcmp() with a length of 4.  The description is an arbitrary
> NUL-terminated string supplied when the key is created and is only
> required to be non-empty, so it can be as short as one character.  In
> that case memcmp() reads up to two bytes past the end of the
> kmemdup()'d description (which is strlen(description) + 1 bytes long).
> 
> The result of the comparison is not affected because the NUL terminator
> is reached within the first four bytes, and the overread is normally
> confined to the slab object, but it is still an out-of-bounds read.
> 
> Use str_has_prefix(), which stops at the NUL terminator.
> 
> Fixes: ed6dd18b5aceb ("RxRPC: Allow RxRPC keys to be read")
> Signed-off-by: Lin Ma <linma@zju.edu.cn>
Not 'net' worthy. Possibly not even mailing list worthy, but we
can still take it if David acks it.

/P
