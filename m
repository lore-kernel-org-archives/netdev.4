Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629455;
	b=ezSMNb8boxKXbc1jLm82YiDGkNpYzh2wU0bqlZvb88PnPZGsHcOPbYAcyGNL0E+ZEfqs
	 2E7o3nS92lkfklUKlufb6WzRQPbJvOa7mSj1uYLjQj+AAI1FymHZF/YU5yoiqwOzw9aDP
	 zz+hHp6pStfbsv8lla5aiueqK4VRGvtDWhkSzd/KAkMWhH6izImVIj86WyTK+LlMz9BPh
	 23gt9fHYS1Q57kq5PQ+AYhSApQDzZcbX6vZegFXhj8FvPxd8vdg4TLXAG1qKvlUGZ95Bz
	 vIwfNGQ3268u+56bjUN1Ji30W1CvfaU+qQ/YpBE1I7nc7I/YFrzXaYB0KHV//2yUxQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
	b=LIqYc1K0JDB05kSui6qWQPaSxIE4UvGFE3E34PHycFHZzMozcGuIj5z3TAVE0UkojBmo
	 TcNxU7y478ntKWx2v0BhE2cCCqw9FPhjlDCxVaemmiphg1xkknAt+rY27VyUvNxy6d7Nm
	 EqdjoAYuc9F7XsUVOLAfef5jPKldDmUIz2mDm1Hl+JVxyWs5XK3Jb8KO9JLtOIl2JFaAY
	 X7lXyJKT7OMkMFgR5rFrDcxDzwNbaM8f4ApfGXAZaCzmCbkU+vY41AFNxzGk5WiZaN+Fy
	 p2103212K9O86fEz8wvE9gLacDEbYQumv+daFkeIXHLl38YhwjXvB/36ZaSN0aDJ2ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsIWMAs7;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A07606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsIWMAs7
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a8eed31158so296007f8f.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 23:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629453; x=1797234253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
        b=OsIWMAs73dStb8GvR8MabRSlx9JXVhjSv/ZULUIKDMiEruth46fnhO29u+1m1HU4Nr
         4Mjm17WoSR6dso+H+/RtTC72fS9/Mzpv/43uor0iHDKT2MlGLtMH2PDlJaDg6kcDoGl3
         BF1Yez8uADpZlsqc4FA77m2Hx0kQEZ1RcuMycMJEnFVIChpJbqD08tKeh5DZ37J9nIE/
         Tv0OK4LLcU+4vXB6/XIdYYsdF3N5sjrzLjCqAXgMIF4M3/V2UiMYzxky8JyoPGa/CSyC
         fPAQtHTj6Efh7kz0QRTO9nFRbcCmx2/NW8SHSihZ4f3po6AmfikdZuQIujMHMD6E/ty1
         VqAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629453; x=1797234253;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
        b=QGF8t/08D64jDSXr9Eykf67n2ThUOML76q1+8PIbO6H5vUlleBc26HJhxaFGy/bAXv
         yfN0KsJIiqY4Nw54+sOB82A5vo2s9q3KX0/DzA2tJ7to3w4FcxBJNrnuuArakjlgup+z
         rGclZG0tjJjlh29iT2+KRKk8YwwAGvaBX+rRByK928OAqkEzfiZ3cY+XIDlhodE0/wGZ
         3cXzBusMUKw48KIwpy3nWm0gL4EtvnRm8JYbjePfkvRHvkyATNMjiq7XK5b6SFr5PLTb
         XaiT+6Rtr628y8PdHFRzQWROiXvSUMfRgUFvCJXooLkwdF95DtwARQV+zjt4mXuDVJM2
         C/HQ==
X-Gm-Message-State: APuU4Z+JQ4GpgD2cMbxVQwpj9FJ8YcQSLJhbcHO4yNFR2Um0GL8KtnBv
	bGNDU6tzrjvKdaI86bjuDFgoFprP5irRb645hTGAbIXxI4WbHRqzgU3RpLmZER5i
X-Gm-Gg: AZFdTZfnWSgsiZdcRLikLUXs8WzEcHqn89Sc5tg4n1XWAYaV10yj29Yl3fKIzzmtEGy
	jfxA1e0hrxYbTOiVXfmVYb+Z+lzlYC8w07XIzaYAAkDOpR3rqeosQqT4JYeLhDUn7+ozcDXhE9h
	LgywoTmdt2S3Xku+uNGUHs3ogEbiOkNJZT5qzmeSud4HeiicdzA/YaZojKMuYJD0KK67vXRLr8b
	HOrty8Tc4LFjlmoNXE6pBQtAS/pOpU02RHKIBbf+i7zZ1laLisxhYwcOaWiFF7XBssAxk/2oy0B
	2zZM+2lu727l2pVJLPWlQuEUY8Z2RyKVZQirqvmqUzExOR0mcrrEQwHW9E0wON8wW0uhTfeCU3B
	kbbXTlIHcEOZZuFPgKTS6X2tJkAnh6sKVMzs3Koa7tcOQyIqJzSQxspwsIi9KfxjR9y0UESbleR
	65eZSUphyRoGbWFLJyOBXBeNMocDTBPF1418w87tPjOhLfMCF9U4GohbhGG1KbCwx48OeGHVijG
	ET7I39DVxtSOlzuQBJOhMT3qPSyu61bx7ekDx3y0PFa2Y+BI00rNF3pN/E6RaY47eMWDq53BGed
	h0XtyaPVWCRT7JcAjkjdvV0Gb5djZO9E7xhqgZD8fxc7Hqt60ciTEz4B/UUnW1XngBxoWKgvrEf
	bMvTWsVh6HuoPsnSj6KM=
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr148547715e9.1.1796629453290;
        Sun, 06 Dec 2026 23:44:13 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm22969014f8f.59.2026.12.06.23.44.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 23:44:13 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Mon,  7 Dec 2026 10:44:09 +0300
Message-ID: <20261207074411.67912-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
References: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 10:29:22AM +0300, Bilal Yazıcıoğlu wrote:
> 		err = usb_submit_urb(urb, GFP_ATOMIC);
> 		if (err) {
> 			kfree(urb->setup_packet);
> +			kfree_skb(urb->context);

The Sashiko review [1] points out that this kfree_skb(), and the ones
in nfcmrvl_free_deferred() reached from here, can run with interrupts
disabled: nfcmrvl_resume() calls nfcmrvl_play_deferred() under
spin_lock_irq(&drv_data->txlock).

Thats correct, and this patch introduces it. It is probably harmless
today, as nci_send_frame() orphans the skb before ->send(), but I will
use dev_kfree_skb_any() in both places in v2.

pw-bot: cr

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201072922.16127-1-ahmetbilalyazicioglu%40gmail.com

Thanks,
Bilal
