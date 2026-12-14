Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248245;
	b=0MXIq1zLkYgfhboKBzhsTOegNR7dK57gQz132FFnkvLp+wIarRiT0MggYo4Z8ZczDOXX
	 WQeH1DDDEPMiKOq5lPKi6ap3IOy1HlcU5NSAsDl7qKscghIWlHZyKSw6rGg45Qt67xrGk
	 Ze7avIUFGCfdkA/6990o80el3/T6R0W1hJ71RNhZec48bPF1yQWO7iJCPjWRws8nVIl3C
	 ul2JbkU57BQu8a3TnaRpfyQE/EjZsUreHz5YBUjCBBeOZxqfpzkRsyuUC+nFhR4pEz1Ne
	 yIqtrV9nw7NoJKSR5Cuw8VGPMnQZd2LbXYp9d9wwaApg5QrlxnRQx/KVJHMgp9oEYKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kDk1yyfP9Ju0ajrLrIOED+D/8KrVTHQhGUU0iuZYxAY=;
	b=SlZgFrO9Z/LGNNv0LuHcNl1YlRzfsh+FnJTxIUKldit6mIefh3cnfREZU4zEFKHml6Qx
	 kmzJzF8ZmRtqq6tf/DawFLfXA9j0M+D4tGAT1xirbfuizVPqERdPbKGbcsLkUsvbyH8FY
	 Kkdo1wLm3m6SUM44jUk2+6T/qkI9JuIN/CkG5whDRecLekmj7bX5eJZ9sx1Bc+l/dEq2E
	 ph9JnbzJNFazAASB87S7Kr/OFh8NY8aMbIEWVMgxmC5Sc6ESmAycuOwrxPVojOZ40olts
	 ZeCrGxgafXhJfEoz+qaAt8XCoaZRYMHE6sCXngJY16ecGNGZdeH2sUsuy4jI1P6R8qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkJoUG9D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4878E606A68B
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4878E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkJoUG9D
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad1db7e31so2015680eaf.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:37:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797248244; cv=none;
        d=google.com; s=arc-20260327;
        b=D5g9Lg3nU7erpPAfBHJgDNdVh+fqggzPbD/hMcmygAiDZA5PZVG7lTVltLD3r4lzBj
         Unagi5aon+pyBC4l4dSBwZB+GVfnymRCZp6HBIkhFctIWsdkc2k6DP+0qUyPO5babNLI
         a+DSwBHQW29up/vBX4nPa9I3taxqf4s/gVk2i+sLB9T+4b6GIznoDhLzkiWyZnlIK8Ms
         nzSGZBcYl6EqclZCHHMdEP4JKamfnx1cCjn9beSpSq13mTQqesKa2lNP9pgBcHojfa/x
         qzaIfOyf1OffAwSQDeytxNn9IYBa4ZmlXyNoRs695Uu2qo9paqUEEUzjPszxWKSDt3e3
         //WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kDk1yyfP9Ju0ajrLrIOED+D/8KrVTHQhGUU0iuZYxAY=;
        fh=+RHVED8pnNJXEmS7qD1BM2/NzIagE1C08R38dYGvZYA=;
        b=JvTt4UlyLOZ+WIERgDk8pbUGAogFoK3uef97aNdUiqHTzVgivvUCKVryAPY+aOpuVy
         lvSLTsA229/TCJX0aPsOICqj01VLxum7KQ7nVlRoBFjb8TVWccEmFndRHRSK69+j0VwO
         z3c1UUfriLB3cBSzFucgIis7XKCWdtSY9iHV5lsATOwsLPwVCnylE0z0WHr+oJTASEMl
         0hDq/aMlMYrIK55TcBnxvMDpba8S85JmWuUy9MRfb0XqC28SAwuUEjl0NV332EeZY7W4
         nOMCXbNaE2IRjTURGInHQXvbHxR3qCW9ADB7q7PVsQ6xQZkM8MYQf2REGqRVBqGnyT6O
         qLxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248244; x=1797853044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kDk1yyfP9Ju0ajrLrIOED+D/8KrVTHQhGUU0iuZYxAY=;
        b=fkJoUG9Dr1YFS+uxIW0Y8JWgZe29l3rZK4R6NdFeyuTBxjoFrDVp3IjqKvTNYEcBOf
         859IZnsHgEJPuoA0VZC0znjQIRqet0UCmwbqiU22Prc47bG97Pya+bqSTTtoXxHfn+yQ
         teaNije5p8+Lc9LoFvDmv/RlCJPyArPRoY7PFEOoKnsK7jyPqIyBhGr2xSggp/gb8CHr
         jK+wo29vuQeWrU+S4Q9ma/ZYDv2gTkF8r64E2Q3onzQ9GYpWcyJncLEvrOmzC+qoWJ1W
         /YQs4q9s8K63JQXXC3wThVY1vMnIOKVnU2Rnar++tbsy/zhZziFfHddO9KaYu6C6E7/a
         egSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248244; x=1797853044;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDk1yyfP9Ju0ajrLrIOED+D/8KrVTHQhGUU0iuZYxAY=;
        b=1g4GCYwTV2JpnWjjmJtifzK5LR5U0kUh3Y9Ia1uW1KWRhBMkWGl7zWAMreCRUajGE9
         LsYbDHGLUUe+UA8QJNssQTzOgxGjmlw3EEyGtDoqXnuExZoWkwpIEJMxh7In5/8xzjNt
         DaVlLOaORqKNIZh2FtCOYK4j3YHWuojSaXXDC+YbXxoJo+xCjTLPy3Xx/kel/uxZ3lcF
         Y+m+QEjF9jNh+r520UMzs6GJEZLnbbbLievIZlpuJe79pMkpRgSZ4diCwXzWGENYa15p
         7sQrlnbVn50mz72NYZP93l/PcHqYveaZvcplTaXb5Awtgth3gn15+FRQVsbyPY0Q1tA8
         ry6A==
X-Gm-Message-State: APuU4Z+7dUK7yp3dIq6YVikL2zDdHfFuCcZphNotPnVw95r/gKlCvSOf
	5HwyEyY/xzpLG+m8S1ndq//A1H5BN8RwlozbVujUN3YoKukbDyzWGge7mYa34n12bgfhmGVaDmw
	B6xGbKN/qYuctzYcbzJVWTnbpUO6Wqgs=
X-Gm-Gg: AZFdTZdlXIor4yl0VaFo3ZMw+u5hmXcAvs/OMKtvPm6dLJQU35rZ9Cn8Acwc8tvwiFD
	kKKZzpPg6Ztd/B+e5nf2gIAdpDm/UZbCnk47RCuDSKeMlPpNQUbNDEBnr5nRCPs13bw8pTqN1Hr
	4cbXwPGdaolCR2jiUU/d6+HxINalX6HL8jzdpkS9p/sE6UB5zqaoa9epXbpG3nIAW/FWa7BXp3z
	JLCfQ5OUudgHxY1NWlKvN3jvIazuEh8mRLBulV6CFaiRjN0el4sxrlr/8OO9J7AfLWd84m3l2X6
	IjDMXc0Li2uTUQ9eR6lqEAePKoT1vO6fsYdYSvVIZROA1L1SIIf/xg8mxq5Zq4R7u4ki/mqenzl
	pN2L/DWMU6frK2eJ6CWZXrtLFUxXi/C2gtdXPiqN//7MWDPfAhsKOnyZs13eCOw7N1JXton2QNa
	i7/6gbbpFsq67txvcDng==
X-Received: by 2002:a4a:ee0b:0:b0:71c:38e9:2d24 with SMTP id
 006d021491bc7-71c5b241d35mr5758862eaf.2.1797248244083; Mon, 14 Dec 2026
 03:37:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211080403.1140438-1-mmyangfl@gmail.com> <20261211080403.1140438-2-mmyangfl@gmail.com>
 <ax99trV7tZfYUJWB@gmail.com>
In-Reply-To: <ax99trV7tZfYUJWB@gmail.com>
From: David Yang <mmyangfl@gmail.com>
Date: Mon, 14 Dec 2026 19:36:46 +0800
X-Gm-Features: Aa3M54rhPWodGzF1mRTeiA6lBzLB4NAdad52kMJOSjIuTZ53gtMwLyIJC6WWeAU
Message-ID: <CAAXyoMP_f2dhM5zRAcuN3TGXsz6njzR9WVH6LDCj5HrfaQjU-g@mail.gmail.com>
Subject: Re: [PATCH net 1/2] bng_en: Linearize TX SKB if the fragments exceed
 the max
To: Narcisa Vasile <narcisav.kernel@gmail.com>
Cc: netdev@vger.kernel.org, Vikas Gupta <vikas.gupta@broadcom.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jian Shen <shenjian15@huawei.com>, Jijie Shao <shaojijie@huawei.com>, 
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>, 
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>, 
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:25=E2=80=AFPM Narcisa Vasile
<narcisav.kernel@gmail.com> wrote:
>
> Hi David, thanks for the patch!
> I noticed that bnge has the same 16-bit TX BD length problem that was fix=
ed in
> bnxt in [1]. A buffer larger than 64KB can't fit in a single BD,
> and bnge can get such skbs once BIG TCP is enabled, because it sets
> tso_max_size to GSO_MAX_SIZE.
>
> The skb_linearize() added here can produce a head larger than 64KB from
> a big GSO skb. That's a pre-existing issue though, since the
> NETIF_F_SG check in ndo_features_check() made the core do the same
> linearize before this patch. Up to you whether you want to fix this.
> I thought I'd mention it since this patch touches that area of code.
>
> Maybe a small partial fix could be to also clear NETIF_F_GSO_MASK
> for these skbs in ndo_features_check(), as bnxt does, so the stack segmen=
ts
> them instead of linearizing them. However, an skb frag that is 64KB or la=
rger
> on its own would still need the BD splitting from [1].
>
> [1] https://lore.kernel.org/netdev/20261208054141.95947-1-narcisav.kernel=
@gmail.com

Thanks for the background. Given the relatively large scope of
changes, it might be better to fix it in a separate patch, or I can
drop this patch in favor of your ongoing attempt so you could fix bnge
as well. What's your opinion?
