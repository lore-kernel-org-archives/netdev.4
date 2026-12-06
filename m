Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568643;
	b=T5B2ARspAS8IWgwppAnxOLqC9tLh29pjB7rqEHWRmqZcWQB+3wiTaOjMwit/3TlNqtHz
	 cWX2wHWNrXoc08VTqkHHeUlZg7kfHdgvcjtcvbdobJKfQ6tF7QSyXwjKjcyV3nKPf4ywg
	 iI6zcaWJVwJAwtwYcjCY2j4ApuO49i0xcPEae76AAW4IqeGZf4mBl64+nPuPFfZzlGFXV
	 dKe7AgpQhpSP0XWPmNLqoxiJLeT0zvsk+NR+JfT2w+TDeXg479d36I4Ip2Qoudv46waIb
	 vvJUmUMtLku/hacfZ3bblaRxIb2wggyBw5MFT7a3Lh5dPEKplIDOQ6A5ey8b9ocwUzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
	b=04AlbFoeiGmx1bi0EVevTleAVsWvb5TqK1Fah5sraIBYjc+1vSaUFcXc1Ahehk2FaYT5
	 SMqu/MJBgCR1eMPz1T49rmfciPcXkd48c+BpU71mBixtkJH0ij7jWkjjuJQeO2MSSNqk5
	 THV7zUNP1f30NBNOHjt2Q3nYUmH1Np8NZqOm3+jjbUy6sVanx9/ElxqZl40pCz7QCW8cK
	 WqeEJsOyRDwwiXebqHFoEH1DH5o1ndiUGs2Ia/tJll5paC7Pg/o4gE5yDxfOsVxW2yxzu
	 SinEoOPDIsr+IG2ye5PsF3f6ESNlivMsdVAXWYYMDqoKF1c2AKuq2i/NfbdPsqoqyeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyhFT99p;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C68606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyhFT99p
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf7625cso3111917eec.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796568642; x=1797173442; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
        b=pyhFT99pqziMZH8fTq+yNEnNFregFdSe2zAG81HaoDPF5rV42wlYKNMARR1s/MY0xe
         bmaAOoYxO8y5PwMrUQnRN0FCLI3rLvqqPkdNKWmGDznIAOxFqlBkRq+H+yuK6bYgRqZE
         Ox0g08mU6fixz650TZFvS6OtvRUKlcP+Jnzob0DgRet10pMH8CH/x2PTZ8TCcDJ7J/gc
         jl3licq1Xd8z3Rsu7GMpaTs6S0rjvsQAensQxjzWejLl8/HVxK/XJsmxtpjKBh73ssB4
         OZKbHnnK/pmq4OkUK03Ci3JFu4s1soEww00KPtUkscTtxo8wlDE08PgLpldcJ257PiT+
         HV+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796568642; x=1797173442;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
        b=klZrIYzvF2tdgpLBWAGc0Ui7c7lUyR7JCOuc1iLjGn/dXjYmBSgHfpLQZ81wZBD2FE
         n61kLOrfaWwmMX8JTGZglDYgCTq8eXWIzb5XPvD23ZZzAulusyjcR3TzpPgHbdhtWnZj
         rfxxaSLBAl7g/4jgGHuXI0alfcEvMrt8iDNeq4y5fwCf0ktZx8RSTxPCNjuLa39Mc4y8
         4IFt713o4YhgCtvN7xbeCQdXMJNbnGr+I5gM0f87MLjqmLYvS7MwU6U9t7aUZbjp9KVc
         GgAJUDRNTopA+QuvrwczrBxNn4O608LU4DF/9X0NJdgQKY3dc3x2puFV95dkSHWFK5s9
         CXDw==
X-Forwarded-Encrypted: i=1; AL+hErFLugT4mQoP/LgYmx7xKAf4Gzp3U5lbK+xzrurj5QkMIlrwzaPqWw02yc5nVFllFi09Q+p1jK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcAiez1DhUMkq8MR7zTEO3rhK4xOTgf3stLO0oSi9tIC2X6+N2
	5buoxtrP1shVlEfWiktx3JNEa2Du/5wKr/ShgDWBEYJ5ZrCeNakhrMGr
X-Gm-Gg: AZFdTZfQewH6l5B9MAqK8XsdikHn1AfTXD21KJfNfRdqKxAubRbtBhQjtt6lmN196j2
	AWyZxyolqggarKcBfJBz6MYe1UPzRzV/LO6AxgTDL+MpK5Vv/DqTDKHpoSWq+EaEOWhBz+BK6YK
	LhkdMYEExSs5o3UEuBRryDwxaZhiEBiZJGAoLNktVLJOaggKfUGpVEOtsfVbDf0nKCxjzBXhcuX
	NVgvw6WfunlLjfPmi4zXuLc6LGFs557+1jBbLk5IdRNbFqXFGAiIvx9Umd7/fm9AXzRgv+ICkHi
	gFsi2ab78+d193E5BpG799HMpUe0prhPzBVbOFgl/1yU7LDcKlHaXHZSZwfQEQnVnBTDPhVoCoL
	8N0y2N59AqFpj47PMknhmqUrMEVDLBPkVc8z6OXRa74kbt7fJ/0TQ7mxPTLc0PuXMSuzbLma69G
	albBIAUHOw6mjuFi4mmGtAuoahbeGThUYSFwDpeSWx6fZlHHNdan1zmzlmB7HdQegFTOFZxrf1t
	pjFnUqlWvM23AE7sIVRaS+VD1MRStXIfEOK1g+OwENKfmzsaY44f3Pe/FBQrs2qyVI0PGMJw7nP
	ruJk846L0E7XJNoJ4fRiLksAJzvhEu0THw==
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr8467944eec.22.1796568642430;
        Sun, 06 Dec 2026 06:50:42 -0800 (PST)
Received: from user ([2405:201:c052:b08b:98e7:3869:1e42:af48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm28404733eec.17.2026.12.06.06.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:50:41 -0800 (PST)
Date: Sun, 6 Dec 2026 20:20:14 +0530
From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com,
	kohei@enjuk.jp, aleksandr.loktionov@intel.com
Subject: Re: [PATCH iwl-next v5] e100: prevent shift-out-of-bounds in EEPROM
 access
Message-ID: <axV2Js-iM3VkraOl@user>
References: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
 <179656819488.3307.399799721157617185@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179656819488.3307.399799721157617185@kernel.org>

On Sun, Dec 06, 2026 at 02:43:14PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch using the syzbot reproducer and the corresponding
kernel configuration in a QEMU virtual machine.

The patch was not tested on real hardware.

Thanks,
Pavan

> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
