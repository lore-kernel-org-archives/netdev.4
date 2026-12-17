Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797478666;
	b=ou+FtgdgzAcW/jLnicv6wg2/Y3KEAaEHR0pbkgceMnkqVSbdmpRvN8LvsugoPZ/D2Xbq
	 upeW73Z3rhy0+mv1BuQkukzGYIADU/Cul0J8D3YCC11zRZyEOFR0emJvwS2VH4xReN2xm
	 ckXNUMKFR7htQNLnS26hzii2iYDudM2NpaJoqerL4HP70DwhgdaACF8o067lSfwCQ1xeb
	 nSHxrr74MG734fGEbSJAMbva0F06+jiKdyNKGJPGkY3dBG6z2jn/jHU/tcJhDK3D7iPau
	 ZjZfPCD9bsoXplBDuTcsl0wGRxKc1N9ZZ/oJMuJIfrgEWD6MfEEnUsQO1qT0C1qfuMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
	b=0heESeEhBOmoHgTs2cUszS0BIGx21BklBACIeWruqyqiZ22domYLqngHRhXN/qgxAPcF
	 Go0DR59wGTp9MTcEsWH4jGI2HvR0f8J7hmWQwoksH3iPs43sbhYTnwRSBeOfgCUXzdf8h
	 FsOO5Uyh41pBo2+dcsanrPUx0iJ9822U+BAEH/q6XqndX68iyHILtY/WOYPPpcaSZayxS
	 d+Xln8TEL+7PjU62A9LiJ7vnR/f/FCl9zwlKD1gee9v3InAyBmYRuKtWcDyqJpJ9HdlBm
	 SBkCwnPzTG/C+vX3+K0ov8DN071IN/tlSC2TmYt+OnXHu9foq1nAOHUdoFxF4QOW3gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/OemE7a";
	arc=fail smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE14606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/OemE7a
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-680a9acf9d3so250595d50.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:37:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478665; cv=none;
        d=google.com; s=arc-20260327;
        b=rnYeTnH21OVlx+RfP36FMcZ93KcH8RLbIHC8vf7ZOkIlH5q0udmBUhZtKduExTKEYx
         D4lrMpZ2dohkUZDIeWzBeOuoOqLNaNgMuZfQuf+4JRFlBKvb7ZpGq4qFcUi9hwUWQZ0I
         2AQJ4dFXHjnlD4MeNK0+L+JFOYkrfanC5mUyq4CgNy5l577ZWvsV/7KXOJE2GHWW/3Ky
         +doc0YLZmmkRIbp6YgDC9LVeJLEtBlou9cQMYhXy6qyeuWs1d/N0lylnmViakGKa8p88
         TlkhpwxWVXIdTWFwn9Vcr8pzJVHVxLeCAe2iVMbqEtkwGfCgosjOb/Tot45cxKU0MO8f
         Llvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        fh=x7pq0EUglDV9HObEx9Iy25INB8pVPXbOaQdnYYhTp3I=;
        b=ILx3Fgd137AnMPOrZrnw0u2lTsM68nLRblYK7RZJ8jFjc8rC+EGXCvVJbKoSAkCxsv
         EK1BKIq+rN/dmR1jJVpQk1b+PzLyBR2/sijLV4QXFUWhMSN6VUdR2CkFKhXXhF7nubwh
         WegjE3mFT5Xs+vYdCoydMbhvsaLPB+Nh6j1oZNAeE3qtEI2EpLkzXX1I6ZQVRyvlegDh
         3rHVD4Aj92pJGTZC4rtPVPX2b1hGQV51WHkqU9tWUGLIOEKBGDK1dzGKgNkrGOWuO5XK
         MnzLXp8keDdh5TqJR6zdSN3oeVIpEUfkSc3RIa7GwSONt90FVV+UHYkKWjPE3nCUoPcx
         BQZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478665; x=1798083465; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        b=q/OemE7aAkJrFsMCa4alqdaCyrQzXktMyCRUMY9iEYj3p8VmDm3IvrbRRat2vhsjqT
         b84EdZUGgwe8k3XX/92g3gr6hpldLAasdoC2Ug01PtxrUpVJsavlqkNAAfKZxueuNXsD
         lv9bRUCBnnqdRV9eZIqk8eIdIFTYr/2BGBWrxnVNaLJF8r6JIGnynVzMUsgYm3K7BdrK
         yThYxw7APeV6QW64i346pkULJWt34Kx6EyaubMj9rS/rHwGfj7oD3Ku25jUouzNUvp3L
         xyjfkYdpLLAv/jeOIMI2+C37WVkAk2/9jsMGhEkmcM/Y98FamYMOGliQyu6+CGdsgyau
         K4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478665; x=1798083465;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        b=sBow2hUZuDUgZ7u2247irSQzCHXMFD6H5VJHNzTUUG5c9GQyouhczgZ/Tdevpocvvh
         060HCXmXlRt4IKbhgLSAnKQtDeEYBcLKvAlQT0ws28X11WcETJfk1ujen+dfVvlYRgzd
         1jvQ0MqGO0Jm9ViGzil6EIST/TgVDe5FbPQ+807ls3aGUQKCcQ/K3h9gpYsiUdDdsgTU
         qCbrBYcwf6vIcVE4o6KiFvgno2ReI2HAFeCLKnHoUqCjP+aFuVREpeFz+P8YbonjfGKi
         WRImo0DFQkVxjqEsZYOkUL3WjMc2l4w6ZyrfGBOkCE8VmzKBKPUhEyvHhJTTfWMMAs++
         JKBQ==
X-Forwarded-Encrypted: i=1; AL+hErG2i8DMdFS8A707T0vcBNNqcPlpyoTPrW7CPGtlz44DpIhaNUmkTMtZTLGEaxV4VbNzZaCxGtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+c9eHP9g/5ovwx23+I033TAF7h4+uevkGnbr+LEobG0VRfWMQ
	mDu/3hCdy2RG9MTJ1inlNXhRLzIc+/Uory8IKkqtSS2G4qM4BolmY6RpnM0fvgJnEQqfMLvZCYM
	75qWycL5m1js434NzaYN4xNQ4mV/CVV8=
X-Gm-Gg: AZFdTZf5LtVnwchrqC+r46Tr6/AF+Zlc8WMGGiZtnZlidd1i+Z9+C3M3UwTH481TjDV
	+IZi2j2Mxn39lxk5sMltqsnAg/zUsVydgYEpD6LxwDJ0fGLOcQ/W6Q5N8sAQOpdAsGXzHmBFdxi
	WYgzz67jImrxWwEVy2g8Y2T5rEueyaBv8rLCra04Q6wcXYWp/f18ax3OUX94+DnL67l1ByJJYiN
	ntJ+N6u4KqcSdRinahXR3U7Hu7ZIvoFgsS6RO0S4pKTBYVq1bXDwSgiLpz6KvyKjyFtEPu+n1zB
	TtEfkG1nzupwE+NpEV647ON3wa5lGFI17QZbd+wcIvczfsX9p8lihjtUsm+x3/v1aw4TDraV7w8
	RcYVHfwdiEJ+yZut/0JVuYY/9SEkNLHAn6FQVfSRbwCvTXxeUrYDo7ULWyhX1zW8sGX5JKCrucg
	S0yGkho/BXAB1PWkqGRwdHJGe9WmnMU9R2fPQaO6SsNl/cXBYIpwoVHJw5trDHtW5iQfTES3oi3
	ZZfrVBVuZ7AISdoEOrlito8kYebWq1xLb3KsnYOxj5fnzTumKZDBb3/cyqcu7c=
X-Received: by 2002:a05:690e:814:20b0:680:acf5:29fc with SMTP id
 956f58d0204a3-680bd5d01f1mr152971d50.56.1797478664828; Wed, 16 Dec 2026
 19:37:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 19:37:42 -0800
In-Reply-To: <179746007822.3136.12897444930104839765@kernel.org>
References: <20261214091700.500-1-luob87709@gmail.com> <179746007822.3136.12897444930104839765@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 16 Dec 2026 19:37:42 -0800
X-Gm-Features: Aa3M54rJ2vLvygQ-w-lRIb7Ych5ukITGubd9W-0_BkqAg4LTbBkUvNPu37cnkZs
Message-ID: <CALa7h7G+fiRqq6wQzXy8oScs8Jne_sBOA7USWFToy3C7uX8LFw@mail.gmail.com>
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com, alex.aring@gmail.com, 
	stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-wpan@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 10:27:58PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> The commit message says this check was added "so stopping beacons does not
> schedule an extra delayed tick". Does it fully close that window?
> ...
> The teardown problem itself looks fixed by disable_delayed_work_sync(). This
> comment is only about the runtime stop/restart path.

Thanks for the review.

The runtime stop/restart race on local->beacon_req (where
mac802154_stop_beacons_locked() uses non-sync cancel_delayed_work() while
an already-running mac802154_beacon_worker() holds a stale interval from
before RTNL was acquired) is pre-existing and orthogonal to this teardown
UAF fix.  As noted in the review, the hardware teardown bug itself is
fully fixed by disable_delayed_work_sync() in ieee802154_unregister_hw().

The mac802154_is_beaconing(local) check in mac802154_beacon_worker() is
purely a lightweight best-effort check to avoid re-queueing an extra tick
when beaconing has already been stopped, without altering runtime locking
or beacon restart semantics.  Since the patch introduces no regression and
already has Miquel's Reviewed-by, no respin is needed; any runtime
stop/restart synchronization of local->beacon_req can be handled
separately if desired.

Best regards,
Bin
