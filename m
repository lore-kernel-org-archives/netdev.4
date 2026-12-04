Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394420;
	b=SnHJk2au8Sr5Q2r9An4HqTGm2N6h8J4ILoZvxSrASoheL6wdamEQ2uqozedzfnlS+vZP
	 jh9ho2FJ7Ygf+93ZdwEQLZL0LaK85D+3GZVe4okjXDM/GBs2dVal1koyaZUZwoHXP7w6j
	 pm6Bya/RSK/E4PLygMBB/LNvcc+2i+AkuwLBNrkVzqJ7zp4GdQ5j7hE2d6tLJkZtmqI3b
	 O5iyuM1kiT1S0uNWl0fgaxKa+vm5W1ENgyrPBl1ib2o6yKiijVkYAEeVmztuSbp893Dxn
	 dN5XshRHGC5h018Lmc6N54DbTWmeFOTpd0qpVSLy2TavQXXD5e2EMiIbSqcGAkp78TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394420;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2R8NAjyUDKpE0yIjZuxdJ7OdBfi0ii/vqMDRjnlmZ6I=;
	b=y3LPhNxndfwRluJWQWy+Jt35raKwzZurM1l2+BasqgY47LS0ftgqdkMW6a3LtjBlrJ8e
	 DKu0vhvxbluLEo8VEwzAFYxhtH4JpV4ZgauOpyIeWAFZm7f5aYVwMjckd0d9k1RD9N2Kp
	 vXbvLUInd6zfCdhzg/asO5SPgPXbYLKnKvedy1IS+xzEsjh+yktqwnV+RQI8xY1C4p0h6
	 dDypcAxqBa1/zLgU5Hy87ZQArt5oHmvorKHunktDvXJ20rS5k/OUiMRjo5BAUTfCr4LJp
	 o8YVQ1QHc8bVQa9/D4HdJsIY5K1TBuU+AL6E7irE70DT8Gf3Em81MgOj+vuh2spbxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bG3WuT2C;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jsfsd5FL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DFA606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bG3WuT2C;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jsfsd5FL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796394418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2R8NAjyUDKpE0yIjZuxdJ7OdBfi0ii/vqMDRjnlmZ6I=;
	b=bG3WuT2CkuD/tgmviH269RNDo2F81rhNKdW7wEyR1+jqX/Tlm6ZdE1G6asEpuf5eMWQ/4U
	Jz6wdftEAEz/mqaFngDdq1+AL+c8bqgLN+Ko+7hDcIjvmuKhCTtj+ur3PmcGwIMBxGf3es
	dOBOQ0LoEfPqOI0tzy04Gw/EBqhwrPY=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-67-uyqNScSkMQSheBxRihNtTw-1; Fri, 4 Dec 2026 14:26:56 +0000
X-MC-Unique: uyqNScSkMQSheBxRihNtTw-1
X-Mimecast-MFC-AGG-ID: uyqNScSkMQSheBxRihNtTw_1796394415
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so8968575e9.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 06:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796394415; x=1796999215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2R8NAjyUDKpE0yIjZuxdJ7OdBfi0ii/vqMDRjnlmZ6I=;
        b=jsfsd5FLzc1L4nnT8SyKYWd3z/uZGfiKjFq+MEidFQwamengKmccDmujFIkdnHnwID
         eCTnIURKa11pSqelp9fUE+xi0jdVPwa35uYDsRi52wGvm6fQinKomHa6b40Wlmyp/CFI
         Vn54Wy5yMCtKAUe0Rmg3ItAO9dGs/X41yTGvI/uMHkTdubKQ7vJ++ukr+PSYpFT7m9RN
         WkavmpC/HKxRkJJBc2KHnlEe7h/8LYVdM0uhs6CKn66GTuY+xM0iaaGtfu0qso2fwOEI
         WrNKNonSRRiHi8mVCk8n4wHnIKR4Iycu5rg5Iy3UdjyJkOvLLTQGBOjH11All65N5cdP
         Z6pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394415; x=1796999215;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2R8NAjyUDKpE0yIjZuxdJ7OdBfi0ii/vqMDRjnlmZ6I=;
        b=AkDz9G/M8v7j4W5YhCXmPzhqFlHHsKw8lA3tCtouB0Je/f80iYIgab9X8rQ1ecDHAA
         iNOSsSwqMVU+Hc6DtnMDWC+hEyoPbgzqzSXvih8L29IKsbIZAeoRO9no6FTCclrZHXVb
         xqiFfpLsrgLZFPH3JpujneNSDYDIdSRpjXTDMyg1oWDQi8OGmNKbAUU9VVwtEH1D5pPc
         KlxMbTbXv2F++4GR1wLIEVqFZ3+/9KVbuH8G8sAkKg4iEQsKzZF4jaXIwQ6Uqs8JXUlA
         UP6YGYhi6MK3rZnuQusDh0lAqQgm3WztwJuhaZ/dJK9HOGdbKtMmrQb7XZsjfn0IoWvT
         Wtgw==
X-Forwarded-Encrypted: i=1; AL+hErG4sV7L4nPQn7NlVAK3fgxFC4/syYUeaAmGqSZe+jwgocY7SDUaxBfD/rHoDnSaPpNGXp4dKBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BQzSbIUsBHuOi/iiDHIR4YpssHr38ALUA5BAR8eD6/q+6RUIg
	YP4Qt22JhgHJtN7KWsb/Fijwv3X0FBc0jXZX9IWUItNAYsk/O4qmdmy4fbmCWlwNpQZSCR9pXyS
	CW/s2Ay553+WPcJniyRNh032MfF/niIPsgbRJz/cMrrU8+SDdIdEA2jkeVg==
X-Gm-Gg: AZFdTZdFabJ1uMY/+55OoChJsJRhsOdy4qNzjnbVt1IzB3oQAU9ES/wB0H2xQUi51yp
	LfHdBT50hyLjagI5JoqM0f+zM9KtyaUtrRwyshd6w1Rha5caXL5CtvXNiW6kJMwd0+tPjcygspo
	OkqHwlpOvefOcyC5HxcCvTAnIXZF/AWeyH19uEVD5M4zc5b9SF2aET7XpPu982T/TY8R+QIFfBB
	8luX73xnIsEvBnAJx7j4ZzVIVZ2PUJv9j2mBp9f4ylUXFWEtBh1FHnnKWoO+emaRNT80dooe+Ic
	HWVMeI0n1agDTMmX4c/n8tEpu2vK9znI+VxCTzZLEgA2Hh/Bl0Bo9dfgzYVzkH3cxogJxWihTSH
	swFhvduIxHXnInavT7Y8KqZKSfHjwNXvNvxkaV3DA6MNJ7fLkrgwa4C2XljWBRIdGTA0rrD2t0T
	zTKAU6azVIcrjaFRwzbd2ouzod9NzPFJIWTym0/ftRzgo=
X-Received: by 2002:a05:600c:8b5c:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bbeb8b9243mr43055335e9.23.1796394415196;
        Fri, 04 Dec 2026 06:26:55 -0800 (PST)
X-Received: by 2002:a05:600c:8b5c:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bbeb8b9243mr43054635e9.23.1796394414737;
        Fri, 04 Dec 2026 06:26:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm257176265e9.11.2026.12.04.06.26.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:26:54 -0800 (PST)
Message-ID: <d4163dbc-4bf4-4aa9-aac7-818d15e06c6a@redhat.com>
Date: Fri, 4 Dec 2026 15:26:52 +0100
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
Subject: Re: [PATCH net 1/1] net: kcm: check sndbuf space while building a
 message
To: Zihan Xi <zihanx@nebusec.ai>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, willemb@google.com,
 horms@kernel.org, brauner@kernel.org, runyu.xiao@seu.edu.cn,
 jiayuan.chen@shopee.com, leitao@debian.org, rjethwani@purestorage.com,
 tom@herbertland.com, vega@nebusec.ai
References: <cover.1795676623.git.zihanx@nebusec.ai>
 <bba172167bf15db0cd19226541324db7bae1a86d.1795676623.git.zihanx@nebusec.ai>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <bba172167bf15db0cd19226541324db7bae1a86d.1795676623.git.zihanx@nebusec.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 09:25, Zihan Xi wrote:
> @@ -771,11 +786,24 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
>   		goto out_error;
>   
>   	if (kcm->seq_skb) {
> +		unsigned int queued;
> +		size_t sndbuf = READ_ONCE(sk->sk_sndbuf);
> +
>   		/* Previously opened message */
>   		head = kcm->seq_skb;
>   		skb = kcm_tx_msg(head)->last_skb;
> +		queued = kcm_skb_frags_len(head);
> +		if (queued > sndbuf || msg_data_left(msg) > sndbuf - queued) {
> +			err = -EMSGSIZE;
> +			goto out_error;
> +		}
>   		goto start;
>   	}
> +	/* A message larger than sndbuf can never be completed. */
> +	if (msg_data_left(msg) > sk->sk_sndbuf) {
> +		err = -EMSGSIZE;
> +		goto out_error;
> +	}

Inconsistent usage of sk->sk_sndbuf. Please always READ_ONCE() it.

If you let kcm_skb_frags_len() handle NULL skb, you can consolidate
the 2 checks in a single one before the `if (kcm->seq_skb)` statement.

> @@ -964,6 +997,12 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
>   		if (head != kcm->seq_skb)
>   			kfree_skb(head);
>   	} else {
> +		if (head) {
> +			int queued = kcm_skb_frags_len(head);
> +
> +			sk_wmem_queued_add(sk, -queued);
> +			sk_mem_uncharge(sk, queued);

This last chunk looks unrelated. Should go in separate patch.

Also note all of this is net-next material, as broken from
day-1 and it changes the kernel behavior.

/P
