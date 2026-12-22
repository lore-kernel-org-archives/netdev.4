Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949273;
	b=MNg/YDa63jkVI56wdysCUuWs8fcHiKQ9AIlzcjl2yXVXXU2eyUG3DhW0NBiZQEVFxlRt
	 21qtr2XN7S59mFnDfg9p4byVD3MQjioqdvQu3CyuDHkv3s5QAF+8nt3xOfdgERiq6crrS
	 8XZVGbqiPiwoXOEeDaTHK4n1i/DuZoCLGzRsDAlhbKLDGcchX9oDtW5MJRFxaj2QL3v8U
	 3fRBnmctsCz4QSw3UX6fmCPWqnakbQDZjTzSIML8sAaggsjDYLJqEaWo6+u4Q0Zmr+kJg
	 bgC+qLai0wRHo919HEVQxvUFJHTEbaLWdqAQgzSuOvR25J1ydnUa2CVBew9fCzvx9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949273;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/o78Hq7g3zUfEdzMMMuKaBc7FdX7rnaYrwgnn/1SnMo=;
	b=UEup1zgsYmmVq5vtYltXk713rbP9GvzK/I0ist/Kr7WdLxzh+yjI2f5KsnIUjcDFb14y
	 AitkgdWXhfWuUK23pezSjCwOs9XBe8jxILDk6Yg5u5dV6SCeZ5HvtqYKtUsUXKZkiqbQr
	 5z5RVDov7npUM3yNETynT8uDs+M5JC1QkR/RpsgupIacmtaPjbEXBwjDlFarHl6hDVpWS
	 E4GN/h3EbB3pmvSyO46Chi8VzP9Y3tzS+8qSZWX3B4qp5M8r1HM20tuDrHN3c71evQGl3
	 +ULragbz3dc78hG9s0lOnBdBclPKrgo8TI6ribqChgXp8eieNllBVC1L+EnxM6NIxgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yx4VstNr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gdKSfP2M;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04C7606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yx4VstNr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gdKSfP2M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797949271;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/o78Hq7g3zUfEdzMMMuKaBc7FdX7rnaYrwgnn/1SnMo=;
	b=Yx4VstNrLa2q6372xSJw8XH0qAtiZiUxn/R+9cuSX/tUVm10Urx6HVel8Q/xIF2B7VoLfU
	+pHVhmtZY+6vyDgLqgydH5QTxW22ZubkFCWzSLJB1C3p6J7GVfMW4YrMh8A3Mi9D97/AuG
	yAztbjYVi0j4h1L+TgYHu9h3ZreTi2s=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-483-g6NktmRyOVeMPumKrm-9Xg-1; Tue, 22 Dec 2026 14:20:58 +0000
X-MC-Unique: g6NktmRyOVeMPumKrm-9Xg-1
X-Mimecast-MFC-AGG-ID: g6NktmRyOVeMPumKrm-9Xg_1797949253
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4effa5992feso486417f8f.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797949253; x=1798554053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/o78Hq7g3zUfEdzMMMuKaBc7FdX7rnaYrwgnn/1SnMo=;
        b=gdKSfP2MnK8wMWRhTBU9dqOAXws8Dh5cTiOL+s4GoG5CFimxbuSu/48/zNp9WA0icM
         U15ipkL2t4ktqAE6oI4eNy7xI/n+i7wz7KPMZ5J+1JZl22Qdy4eJOrax2+BgVhw/TtC6
         YIGNnF+FtS9VfDhvpawO1TDfQeVb5YYJwkHqdFjtSGXIKcmvxdq551xsk7UN9QNAE8aW
         0VPQSPbsvXHhJl2VN04AhEZ2LigYq960LklEcrxbPSUvO0HE9opXJCiB7Ga+XCpoYoE0
         gvn9Y+AbBEkxTaDSAYO6Lt/KbT8iKGxf4GxzyM7CcZSWd3MEpb/F7C1fmGo/mL9NNqQp
         JPng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949253; x=1798554053;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/o78Hq7g3zUfEdzMMMuKaBc7FdX7rnaYrwgnn/1SnMo=;
        b=KV4oF8lJ3KV7aTZ3EPDGammTPL6L4ySfnonCEZKhLoafwyOr7E+tNeWYWINVk4wXgK
         dFB9yaeI43rl0qbaVWv9Fe22yEMPUmIg7YRdk0V/R6yptIBkF+SSnPeCwO0dD+F8SDeM
         fPUMb+oDLOnLB13Mg6z8xrMYh3crqd5eIEfP8tS435tVZWE/L8BFurtqExseclOitPku
         nqtVN3JraBBM74W+Vylcuk0YJvgKKW8z9KmHQShCca9sD/Sg7I12y/53tepk5M8oswmR
         2p6xzGSX5hykmuePxIUCztFyIMHQOInqjFabnXbvP/0OWoDoTp7rEp1DlswMHKp1EJm4
         SGJw==
X-Forwarded-Encrypted: i=1; AL+hErH3Hpm01KYmr/zeGu/7c2CFKfkdtJl//GWxVrJCZoGDKT71VDH907zx0t/RBzkAvdIur9/c8TM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX2QTn9kErKqs2DyFToi11TZY75YXzIt9Bqn/R/3qd4R+jVANT
	S1e0N20nVMEc6aFbmoEC8GBXXWxiXo+ZJrguafY1ORhZeqI9HUdnIW1Yq9+1aWM/we6foyuR7Bm
	DSbfNsxCeebiOxCH/9PsoLV3ppeAVPzHZWGQ4qFLy3lVFjoGG9rxel2mFIw==
X-Gm-Gg: AZFdTZefVUhEWP7XK8IRDCsOcm72/1nqoD2E6fN7/5KkjZlMRVMlU/qzOKkO0y30ef8
	pSSPv/6H18aiLrSnn21sQgtmlhHM5yDg6erCeS6KORjXdpNwA8YO/GPXoaZ5bVbfvWiyVf/ujhL
	pUaBbRaNLWgdLG3U6JNOtfXFqb0XAlQjFE0aArQkKeQR831uFAWSvl7wsVK5qyvCKkcYRxyMJDb
	lpcG4ztR7CYRTZ76d6G+zYNLCP5w3QyGYWedeGyk4zG92ho3AjO3N5Tn0cq97pncz24viNxBCVe
	yZn+s731UQ57QlvnnOKC16WbxJ9BmY3EFztSx4A68l9sQbDwqIDW7wldTaXpQQdbuPaPj/Fbt3k
	vRfA3LX0bTasnc0E4xePosjERe5sbApMWtfITWn10MspZYyiswkE4+EKqGCEg6vnF1DjdpWWG18
	hzKeQKkJ8koanefh1ZnmEpO2aULEx3IevJZE7fcdo5Qgubaps4N10ZWwU=
X-Received: by 2002:a5d:584f:0:b0:4ef:efa6:332e with SMTP id ffacd0b85a97d-4f00dbffd09mr4403018f8f.25.1797949253462;
        Tue, 22 Dec 2026 06:20:53 -0800 (PST)
X-Received: by 2002:a5d:584f:0:b0:4ef:efa6:332e with SMTP id ffacd0b85a97d-4f00dbffd09mr4402966f8f.25.1797949253057;
        Tue, 22 Dec 2026 06:20:53 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm19605401f8f.2.2026.12.22.06.20.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:20:52 -0800 (PST)
Message-ID: <6a51fe30-461a-43b1-a98b-62f6850c657c@redhat.com>
Date: Tue, 22 Dec 2026 15:20:51 +0100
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
Subject: Re: [PATCH net] dpaa_eth: unmap the last mapped buffer on
 skb_to_sg_fd() error
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org, netdev-bot+sinfo@kernel.org
References: <20261218100524.67822-1-fourier.thomas@gmail.com>
 <179761091358.382735.3629581070616433898@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179761091358.382735.3629581070616433898@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 17:21, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 
>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

Please provide the information requested above.

/P
