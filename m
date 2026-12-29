Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577511;
	b=SxVl5CiL81R+aNzRvt9mwYG+B6AgbRpZsS20+g685Nk663jvrLC6CEwrsHvQXdY+7nVV
	 /mgOBy+Etw1mYIzsrQBHXacxJaMe/umeCrlE0njjNBHeLwgUSQ3UbzH4ABVnizZ+xL6ZV
	 ccSwBrECyvoodhTlIEWor6rXQDhwISp1lFYYWau7jWD38SaotBA3gkOSq6/HR9JL2nzQ0
	 pi1Lt04JpPlKnJm7r60zCQY8oOQbIOoWapEi9vFxfosujkMlSoxGB3i/qLEaWjf5cN8IN
	 Wn2B6uUK6S4qXxpDdhrrLUa7xkDryTPyJ/4jTfqPQo7ndY8jT+LHyu+nVFTkHEjtKpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=e1vtRYKxiZdYBhMT5W+KXH8co8Oi8d/1sibFThaCI6Q=;
	b=bbDSjzxVj//WI3Yau8FBgsrXEOLaMfBFSMIvlCT6UzgaZNjnzHRktQjnJ5XQ58z11yX1
	 ppti8Tw/F8CgPnmkwpRSQmhAceKPMRYQCSNWnYdFwFUbtD8IjOxYMfnkMhl/ing08l2QL
	 a9omJoIPF8YJ6Ysn3A/oYKOHx9E74xinhUiGd1RrCenRPA7AkCo9NGVsjcwGPNO/EBVxN
	 msKlo4VaySA1y4P5krpDjxqOcKuaZoF7tjsJysEodAqPnz/HlkjKlas6YVQHLIIW1FksO
	 eK4gcJ08bvzjIyhiZ5BNF4IKz3kPN441upBMFG/W/2+cMHuVpWOqb3hmzOTlelPl0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="LDdul/Hg";
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E414606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E414606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDdul/Hg
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75f10so1286876485a.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798577510; x=1799182310; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1vtRYKxiZdYBhMT5W+KXH8co8Oi8d/1sibFThaCI6Q=;
        b=LDdul/HglJLVoqiCoQ0ixAW4Dj6civt5YNGsbLY6ygtzsZQz5Fwr8Hb/Uj25oCPG6T
         704CwBe6hx4Sr7fh+SmuDCOmFiyG67Ic7svxZu+nx0DW83HtWd85Rh1GXJatxEjxaulK
         BLc0U8Y/TP9zz5V1S1oGbMoUvtmc2Ic4qATyHhE9b1kuGuDwGK6s0QjKuFtTh8izwsd3
         zLDKCLRpFiVKWmkxKGD3BjIJsvRaGzJIQ7hvCRlmLfJYH/KvKhLQb8F5VMPJCc0WW2Zr
         0thCVJtpcDptLzLwKgkKoRTmYl9PlYyHirxXrB0dSX/qOiNtxi/6EiaC5B5sdwaoOqw2
         QM3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577510; x=1799182310;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1vtRYKxiZdYBhMT5W+KXH8co8Oi8d/1sibFThaCI6Q=;
        b=Xgx/bhlJTQc68PgyD21wTC2auq8v2tFR+7lRK4QJalaxDChoKZrUb0KkHeRJ7o4ehc
         SSKy3fn6dyRkbHQDzv/hCwZ0LLak6sEntRul+bOuB2MoEkY7TrMdjYqTXpDzU/84aTJg
         JeGk3kN9U9WZEyOo2BYoXVH2NTAVb0qrsZfNh001HgmfcfUnU8hcckGxx9V8k2/P954j
         CPGiGScJWTPuo3fzE9uFEJnBk/8X96OoPZBumkBm7a0pjgxVCYhDdEuqtSEoUkKpeThU
         XfIPHjN00GJ1Ie1yQ3cnA0qrqeubShqrGej3P6LcSw4QYTqe4WWN/oIYAXGH3Va2q+3/
         I8vA==
X-Forwarded-Encrypted: i=1; AL+hErFCw7F8cJcKiuR4L48heADjZCK2+ti+blkJ5OXonccmgZVIPLl+s4BWSu9oAV741hlKiD+XTmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzsuuxyRfprSzkPg7HnBU0wiGbvneWFbzkPlfYOYazfJn4HKuF
	OoMjcTwJNfwfgamgWXmBToyWz/OaUv33hu9LhSFIgMntfv0xhz1kgyW8BV/04mbzhI60FWLbY3B
	LmlDTbiWZww==
X-Received: from qkaz13.prod.google.com ([2002:a05:620a:a30d:b0:953:28ba:d0b1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3726:b0:953:67dd:8f12
 with SMTP id af79cd13be357-9562c7c7f06mr4169523485a.31.1798577509811; Tue, 29
 Dec 2026 12:51:49 -0800 (PST)
Date: Tue, 29 Dec 2026 15:51:49 -0500
In-Reply-To: <20261218173931.653590-1-26031212468@stu.xidian.edu.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218173931.653590-1-26031212468@stu.xidian.edu.cn>
Message-ID: <willemb.10229ab1eec15@google.com>
Subject: Re: [PATCH net v3] ppp: serialize channel operations with unregister
From: Willem de Bruijn <willemb@google.com>
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+6b18da3ef22e33061add@syzkaller.appspotmail.com, 
	25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn, julius@bairaktaris.de
Content-Type: text/plain; charset="utf-8"

Haoli Zhang wrote:
> The channel unregister path disconnects a channel before clearing
> pch->chan. A concurrent PPPIOCDISCONN can clear pch->ppp before removing
> pch->clist and waiting for network readers. Unregister can then see a
> disconnected channel and clear pch->chan while readers may still use it.
> 
> Serialize PPPIOCCONNECT and PPPIOCDISCONN with unregister using chan_sem.
> Hold it in unregister across disconnect and clearing pch->chan, so an
> in-flight disconnect completes list removal and synchronize_net() before
> the channel driver can release its ppp_channel.
> 
> Bridge setup updates both endpoints in stages and can race with unregister.
> Serialize bridge and unbridge control operations with the teardown state
> transition using ppp_bridge_mutex. This global mutex keeps a bridge setup
> from being interrupted between its endpoint updates; it is only used by
> bridge, unbridge and teardown control paths, not packet forwarding.
> 
> Under all_channels_lock, mark the channel dead under upl and remove it
> from the lookup lists as one transition. A PPPIOCATTCHAN lookup therefore
> either takes its reference before the dead mark and list removal, or can
> no longer find the channel. Bridge setup checks both endpoints under upl
> and fails if either is dead. A bridge either completes before teardown and
> is removed by unregister, or sees the dead state and fails.
> 
> Fixes: 6a196e83a1a7 ("ppp: disconnect channel before nullifying pch->chan")
> Reported-by: syzbot+6b18da3ef22e33061add@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=6b18da3ef22e33061add
> Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
> ---
> Changes in v3:
> - Avoid nested channel mutexes for bridge setup.
> - Mark channels dead as they are removed from the lookup lists.
> - Drop the redundant chan_sem around PPPIOCUNBRIDGECHAN.
> - Explain why bridge control operations share a global mutex.

The patch does not apply cleanly to net. Please rebase and resend.

pw-bot: cr
