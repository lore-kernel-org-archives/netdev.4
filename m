Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749647;
	b=g4FRgfHDJBq0iMb/xmIxvPX0+ZxvgGi7mDerSZgQgSTz6dCkYIiQCOdjQQ9VDkontqLv
	 dA7Ncn6czPvOJqdst5uHB4Thw7wKvWFjGm8VFbKp0EXe/U40IxCNXWNkwGHBHGAsovTu6
	 nahxtdfrINVpuDmt9m9i6jZN9PY/wmluU9dVFlSsaJbjX/0W8Gn8bMY82XZfnqzXz6Y59
	 fAme7Ygtg1FFTdjgt1w/VntrSLxKZ7uwJx+aDjgUH5BzM3s6oZGUTCyf9JH3rKbbzQMVw
	 wmJ9wXHhjQWOA7oTrmYgJC/yg9B06IsCtcJw8SopPq3wsW1rzFIe0fBGM2mHAX9BqqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
	b=wnjQa221FrzgvYSgM5MTa4JvLQJojBYIrnry4mFzBwxezITMPhCahcDx1nkWQ8j/NEPC
	 yJ/TyOBcfAWHEzPeL9bs4crZhEz+ZrM0qUEQwFY2xBzclJqh7d5eOrkMWFsNnTFlxHA9b
	 rckTKk6QyG0CEhb4c/yHW7EofX8pGpjBQyWfYJtzAg4s8ygpTbZivLgBU/S2b2JdonS/J
	 i3+jT4A12RyzKpSrjeObloqCIU1o9c2fOpSi/mdV96OYXtw+HXb8YzGyc5i3jGC1Dnjag
	 nYYINNC22g+9QBFQDV0FMo9u96ZEL9KIPkboFeeln5G7c3NdtTPEIQ0FDuX2V/53B9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TiDxoKvj;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A66606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A66606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TiDxoKvj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so1179025e9.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798749645; x=1799354445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
        b=TiDxoKvjUR1UYllhY/OYXBA0S/lVuqFYh0WKAvBIXR3lbrX8i2HxBeCLPCmmbFgFij
         DlEregck9n0b42U1N8Wp/gsfcfXo6vxyzsAxL+n4MKdL7zAlljCxiWbZ7ej8h7H6Qndh
         ci1TeQeb5xrlC89rsPI8uFAUYk1eBudLBz7CqjgGTxQW8Vo1aAcDlfIb2vLGPl6EZ866
         VzWpfnGwenrh7TfhxXrQ3AtHLV3cqGPY5p2rx9ywnH9Pz6dezzr3lcjAY2z9pa87wWjp
         Wm1gNJWZWc9dKinPSWy/SaTMIHl/mOTLulWzEcu2Y9cXQ4ziDBGRwsw8oZb6//pjb/es
         tL2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749645; x=1799354445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsbDqqIBwR1DWXq6vNiXC4NwyeMdHYAdfuD1pFNRNE4=;
        b=KGXC6Gaclyp5YpaNS0Z+umUsqa+gFBtx89bp3YCkdehiVEyNgFzAZ88i0sK4EhgDdI
         i/yrrE9uf/3GqVBVZxieQy7FQqXkFdI+CgFxLf+kdtK9IPDfSpdwlwh+SnKqrdzQusz0
         K6wigAy/A0mF2i/04DC1lQwKJZGjZOhUGIivyB6yK5g6wWVST7IIr5TNH6kUNYvJ+ihc
         zuLtWsLSZ8yUlvG9mtRsWQht3U6LcYbrai5iAW5Z14XO5y4ObLaTLj2dgpoIYN24tPiB
         2zdhMQ6sfiqOSU/jE/ilkezhHLJslyyzA0192fGogYtds3rSjA43Z0PzxsK/kkuE/dW2
         VUGQ==
X-Forwarded-Encrypted: i=1; AL+hErHBtdUFukXY9cr1pJIVmFyXv1aDWvUclde+Qc6TmEaEiP/FH0i47X/xKMCSUVkGXJzS1ejoJdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq4frruIGGy6/y9hxQWxb/71vecwTLX/5KrQmFcV/IE8J0l+zm
	3NpT7dItX68PNN8kIQ/m7vueNDHBMCImpGKjGRwZA3igZJdvPX1KJwZmolkYcuWC5tE=
X-Gm-Gg: AZFdTZfJoVl6bHxE4AIzzVDdHmtS2ZvsdAP8tsKxYyhPCn2rXK62M3h88RwmQoIqbnv
	vnr2aq+1sW6MAJp7ZTURIyexXqaf4UBYbQxF092Z64Ax/ECG6OTLD5rjoBF2Gr/mvXVDPLmGcXU
	5oi27Xu6Pe8AZIvkqDzsfUuhwJdAfH51YTveA2dWspLe+CaMX6szMBM/22Xgau0W7rRVUnAu3Jh
	RRe5ItpWS/epFEYXKO5X7kalzC8/Tl6b2qCmD97sqkJnqHJmz6XX1r4XRc0JJ11t4laYMBZNAQs
	AVrKb+KL7iI75rwIIjI0DnlKhyEOfWEL+NUFLqPNSZXLKm+mT6ZIV4b6s2jMvDPR2ox/6szjSde
	Utu+nLGQLWeTB/UMzCVkuU6aak8/LmXkHlnRio+nsjgZFysCXNmNBrTlg/dxNIiDAINHrpjfEko
	Gmng8EYeE4C7/AJiWx59Tui92/bchknpIxAem3Et3hI2XqVNPIJtzgbNlxy4LwvmRuq/vVW05lD
	ZpnMtF+UB5dAjxlRTfShR7ETRkYCgEuP+hqw+szJ58wQAyPKgNt1d0cIP07A4WBtq4XpfuTCHca
	6CJ3uuFVxR22YLzlnyYRJV7ikwhkWCwjj4AtLU4X/7IbmFHF96RPikI=
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr480945485e9.28.1798749645147;
        Thu, 31 Dec 2026 12:40:45 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm600930165e9.0.2026.12.31.12.40.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 12:40:44 -0800 (PST)
Message-ID: <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
Date: Thu, 31 Dec 2026 22:40:31 +0200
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
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before
 forwarding
To: Nima Shirzady <shirzady.1934@gmail.com>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 bridge@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
 <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/31/26 18:43, Nima Shirzady wrote:
> On Thu, Dec 31, 2026 at 7:34 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> No, this is *NOT* a bridge bug! Sprinkling these orphans in various
>> drivers is absolutely the wrong thing to do. BPF sk code has no place
>> in the bridge whatsoever, this must be fixed at the root of the
>> problem, go and fix it in bpf_sk_assign. You can check my bpf sk
>> reference patchset, it can be augmented to fix this too.
> 
> Ok, the root fix belongs in bpf_sk_assign, not in the bridge. I'll drop
> this patch, and I won't send the OvS/macvlan/nft ones either.
> I'll read your sk reference series. Do you want me to try extending it
> to cover this case, or are you handling the root fix there?
> I have a KASAN reproducer for the bridge case. I can test your series
> against it.

Feel free to take it over and finish it. I'm between multi-user XDP, covid & flu right now, so
my hands are full. :) In case you don't want to, I'll pick it up later, but it will take me some time
to finish my current tasks. Note that you might have to go with a simpler approach and always
take a ref in the beginning. Also there are many special cases (e.g. GRO clearing skb->sk) that
need to be carefully taken care of.
Please let me know how you'd like to proceed.

Cheers,
 Nik

