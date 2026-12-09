Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810542;
	b=uqxMxws7Cs9dEio48c4YXu1vIZIBBwaCpSpdJz9CnRiUJxga8UDOnWR/zQpB/TZBjdBQ
	 sqTwqwFyIJQWJejF2f7feIB8bxIIx9R4qRV6lZxiCpiTmoSGJBDZxkurdaWNoLID8TqKG
	 /758yobBe8YnHe5BPJOs//jMUvO2xpUBNWD9YuyWqtNq1SerGVdBJjaFp+At1lbNRsn1z
	 s/HR2nh24F0Yn2FZtEF73DWxYmGaw99GQ1PF4zCCjgOrHrbqUU+HpZmJWnTrRRZ0EfCZN
	 5KFCt3+dpudUZ4agT2vDnwaikxMDh8fjtjJe6wuyZkDKnwvQ3EsSswbjCeAU7Zu3lFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iORz/2Y8Ag+bHntE2SA/eHxiOG0+x/jJ9wC+Ae1kjhA=;
	b=CaIqx1paLoHFeO92ojVkZPzHK4j1hSgIk8AOlolDw7mNcjNa00eiRgks6Tdzqr5zR97a
	 njyhLdGq39ylPDZEaw8SOEdZ9kEp3zh3Z8oyDxGZb7cW1AQ2u20F30FOH9IVv2K3RU+MB
	 1sVKVxmp7uaLVrSRjygS1hDnxYa1WGgjUNg7JSKvhUCHor+kXmMD9TUqNK4zCmwP7cNtA
	 Q8jJdnDEE6BCibmfwvMnUTVe8kGQHEoUxcPFYQPoCg083iGJi9lqow+EPbeOLUM2rScKl
	 XgMmO3GyYU+mO3gL0tx4OUw4zigmXztsXQzsRwr9EV8OVmXx7xZGWJo5saAMFUSQRFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=EyLVXDO9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4917606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4917606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=EyLVXDO9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491846221ffso730283f8f.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796810540; x=1797415340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iORz/2Y8Ag+bHntE2SA/eHxiOG0+x/jJ9wC+Ae1kjhA=;
        b=EyLVXDO9v/XnO+A45gGX/ZIx+MB0ppR+CcqWcGcas5luDKcOXIVNaeCqx+hrdJIKAb
         Ly0k+UPI/mkPfF/KIDY6ff2k51c92+N8+lwNHIMRe3ObfboNcwZ+bT1j4l6NTSG5UyNq
         sFDg6ayTIIEXjjVUWe7idU/CJ7ij1F6+8dV/7HDJncb/RANEKxIXcY2VkfJ1Q80EGWpU
         TYN1rVwKDWoPB/f5/iMW/U1yjxy4YJrwgpFcW3cCl3z/Y9ZJs+qRdXlTXkCnOkQyiCGk
         R8sSTl75DIEAsgVTL8ltxlaQShDCegoBMPwszht35kvjIKOza+ME7B2b1JIXSfMuZCrq
         htIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810540; x=1797415340;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iORz/2Y8Ag+bHntE2SA/eHxiOG0+x/jJ9wC+Ae1kjhA=;
        b=FeVsnhTpG6Onh6NDCKboV/0IT2M/K73VokSTXDiPryZfAoyliS9EXN0SP8ZE+BtdVD
         w+9WWlaG5urqLW7ocbRKGjbTyYeWk7AfkVZGSq1dKkasB6DOaAVmuNp99MlFP1uDOPGH
         C/nw1uGxB8nhu0kKgWT3krjWFzNPCNM+mWUTk3iBlYRmbG3b2jVr0sbIut5yJcbUfMtl
         nbq0cVOmEP+crBq7AmNU7XqqZNcC9KDv2ywOMYNmKH74BTwicPXqYGPyfxX0pzRmotgp
         Ob5HWO3LaF1XMDUoMmFIG/eFni863oYOsFgbtgPY3QVvDkzMESC+V/sdQIfaTynudpvS
         ruNA==
X-Forwarded-Encrypted: i=1; AL+hErFvHWzywyzW/UrYC3brI3nZSI4c7Qj1vrPEwVAy5H5rn+gfySxmBjBy1gpMgPlsEdytZkSiXYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw6cJda17jLeQ6OF9qxR+xnJay+1p+i1pvvhEAmxzFOZVVaBmm
	2QaQ34DaNxyY0lOK5HryrAJLSMbeqCDvrfv7lJv2U/uAtSWMUWz4M45xxf2zBeFK4L4=
X-Gm-Gg: AZFdTZdlEzM7Y6G/ZKZMG9yNWXCAmPTiXZ8vQ8flzgNr+TUpKQjh3uM6N6+nANOaxrQ
	SEB2+9VebcYJSRCtMvuJzeEdQ5enFgnZ4MfiP4pYMok0asvTDi4/BrGbPWt/PXZZi9WnmtTS2Om
	ZD+NHpef9tEwr6YmDbCX4XARmZgyTd1QeEzDa0FN5pKzKTIjNGNADPz5E7yVQo/TfCyHoC42FGf
	1i10yelNFmCYwcYfsAjixWSLe8JY3jZ+5JnC39JJ7YWBZ6WtPbeEApRUPOJqAFuf9VltSz39XZQ
	GjczGPVvc8H9/624anb8R+qVrpX0L1ypQ5TXM0EbMSnEHGcahlct/eAwNqshOYlTgVMjehUtWyI
	oNgKx540ABVEznW+Ltyk+98r21DCNw/c3cijjVVrgr6wppb5wKSk9v2nceKeF5O28WLMzm5WdeR
	oPvfG1WlNmDyOH+BwGI3uQqiu2qHtp3GtH2y1FXGiQnJisiGMtsWwwxKIapt0itFWgHgDajnxVy
	NkQdVaktsddgCf9I2koNOJZ3Zy8tYes9+wlp6DXeSXDvpq+DwwOSIs0SnhTu16zsamaFhgeWd1v
	zqcKK5Kf5/vosRbtYz9j1JX325j6m+eC4gnDFGdBJqIqEpByuMwuAhhXSw==
X-Received: by 2002:a05:6000:2c04:b0:48d:ed0a:e064 with SMTP id ffacd0b85a97d-4e04b781d3amr4128820f8f.24.1796810539908;
        Wed, 09 Dec 2026 02:02:19 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0286718easm5304898f8f.29.2026.12.09.02.02.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:02:19 -0800 (PST)
Message-ID: <11b54a48-6f28-4243-b152-b6dd90f07bae@blackwall.org>
Date: Wed, 9 Dec 2026 12:02:18 +0200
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
Subject: Re: [PATCH net-next] net: bridge: hand the untagged skb back from
 br_allowed_ingress()
To: Dingisoul <dingiso.kernel@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org
References: <20261208205432.4092884-1-dingiso.kernel@gmail.com>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261208205432.4092884-1-dingiso.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 22:54, Dingisoul wrote:
> __allowed_ingress() calls skb_vlan_untag() for frames that carry an
> in-band VLAN tag. skb_vlan_untag() goes through skb_share_check(), which
> clones a shared skb and consumes the original. However, the caller keeps
> using the original skb, whose reference has already been dropped.
> 
>    BUG: KASAN: slab-use-after-free in sk_skb_reason_drop
>    Write of size 4 at addr ffff888023b21edc by task kpktgend_0/8176
>    Call Trace:
>     sk_skb_reason_drop
>     pktgen_thread_worker
>     kthread
>    Freed by task 8176:
>     kmem_cache_free
>     dummy_xmit
>     dev_hard_start_xmit
>     __dev_queue_xmit
>     br_dev_queue_push_xmit
>     br_forward_finish
>     __br_forward
>     br_flood
>     br_dev_xmit
>     dev_hard_start_xmit
>     __dev_queue_xmit
>     pktgen_thread_worker
> 
> Pass the skb by reference through br_allowed_ingress() and
> __allowed_ingress().
> 
> Tested on net-next with the reproducer from the report linked below.
> 
> Fixes: 12464bb8de02 ("bridge: Fix inabillity to retrieve vlan tags when tx offload is disabled")
> Link: https://lore.kernel.org/all/20261208004820.3727920-1-dingiso.kernel@gmail.com/
> Signed-off-by: Dingisoul <dingiso.kernel@gmail.com>
> ---
>   net/bridge/br_device.c  |  2 +-
>   net/bridge/br_input.c   |  2 +-
>   net/bridge/br_private.h |  4 ++--
>   net/bridge/br_vlan.c    | 10 ++++++----
>   4 files changed, 10 insertions(+), 8 deletions(-)
> 

The patch looks good, the trace in the commit message is useless in this form.
Also the sign off should use your full name, I'm not sure if just one name is
enough.

For the patch
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>

Thanks,
  Nik

