Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971204;
	b=aISt4bOxHyOMzeGToijRq73hYnBRa2xYaBAYFcWXmJ/xG60ZTUgFVcrUojMfu9akItPC
	 q4BD/hT+ItQ7DofoehmN5n5s4RQ1/Akd698c+Gk5AkXenQPRm4O+0k2jVZcF62MHOPCIz
	 g8xkZ+QFmXFtyNJKdFDE2easmUJBXfMRlryFJg6wULEDI9HYdYGtkcRzKpoAfYKqCMjH+
	 Hq5W2FbeQhOWi9hCddGt3DbDiWugTqvi2YO1TwxY6NSGNXrmtX1fhO2w5DjIzuiukaHlC
	 FCdrFjOYvF5U73TzCTrC2uiqA0NjJDq0Yisl7zGLLR/jr8SzXZFtTeLOnoQ5wAKfepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KN8KdUCHcnsWNhZjM5yfoYWWadjXXv++ZqpfCJ6+DeE=;
	b=TjFT1UNZ8L8/jv/JJ6jq6wTUIQ1KI6aj09jIKdyEQdA6YkF3FDNKMTgu7tGvDFxf4h4u
	 5e5KwxymO3xReQXa7RNjxurLYoHaArjAwSD59aVqezXbX4tf0S4uT96g8XJZlI29hpUti
	 zm+7qoPUrdZgsBVA4E3A0WrbJSELFttHiPHM5Ca0AIGEjDtgJKRVhg3GRgxwTHiQORenA
	 SuDsCd0nGWTzCwV5HDyOAV81BwXtS+MtDwZffhtWqIs3K0hWeihM59sXeT92T9YZQy+vA
	 dU/6DlcbjUfErxvYLrgzBeixh9aNmXteIkhCWUibptkB5quIQqaSpf6FmcmyADLqG9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="eGup6/U3";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F851606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F851606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eGup6/U3
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566b9e2899so196850966b.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971202; x=1798576002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KN8KdUCHcnsWNhZjM5yfoYWWadjXXv++ZqpfCJ6+DeE=;
        b=eGup6/U3hA3FRoY9oaSTy8AQG8Uq2ASHnfvo9azNtTrouU3oFHpBF1hnovTSrxwsqH
         3/m0W8Fi/sQsPcPbE2zmOUtFcBVBQbP+4jkHdJFUWmTYvcXWywKuhUTyBqqST2wzLmOs
         AeDuo4ZDjXZrS+V0SlMnFVXyNzwz/WpKW1JyhX3E6sWzTZcG6+yZSsagTdabjRgJoxc+
         wUbOgm+QmuEln2xZB9haOuWNaQyxWaUnf2lMhcCZgSp9ww3XShbDfCBY70y1Uto2IUUr
         9lOlqod6umgZ33taDfNOGNPst7TjJUklh8er4lzFqA1B2z7zwUQFgDptliOkknRQ+S+m
         aruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971202; x=1798576002;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KN8KdUCHcnsWNhZjM5yfoYWWadjXXv++ZqpfCJ6+DeE=;
        b=2XYTtXosoAdNyXvd736kdwyyXK7B+4hPKNZj0E3/HDwdlHkHWMkPWIqd/hsLzxRhtT
         yMPwIr3trjT6X64CkfONyxtOOMrAeTEVzuZT2sWlat3BufPWceUZwJHm00PgLSjuCC/g
         UwIDaLdL1k0xP3jlBQ2B/XaYIWz6dyOflAdYP45JHtkB1i/6/0QYjvsRUi/FRO73QO0T
         Otrmj6yXU6Fl4JnQaM/1jFpyjYIZCjUobEwPbGPaY6TihSIGnepMj0X/3NgJ6n6Zumrf
         Ughl5n5x06rqLV0ksOeSmDniPrhTz8MXFGBZWUHz6vUEcDdO0zQHsJKjMx2815mGbblv
         6oZQ==
X-Forwarded-Encrypted: i=1; AL+hErEqhZ3plonLsndaDCs2IZlisO2rHQhGSfBNAlqwB2ssjUsytLVe1M9StihLNYrxg4gQdTtb9uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd1EPtmYDDqqswLOlot2GRrgFcK5H3CrcULLUsj8pLcjJisqGu
	RrlEhNhzHmaSdFWrUfrw8bh0RcwvVysuaIarEtP46Tm3c8qOvIiSMDvubUi880900g==
X-Gm-Gg: AZFdTZeyOsNwxkO9bdaJI9R10BDIDxi7ptEB0j1QKazE5iJIzE7iKBXsp53pgsNu2rB
	zrjdYslrGxF+aPJ+QDF8c02zwHytV51wWsgbkmaNzWv0f6bmCmpmd2d2GaG5/KoCMuJ+cQhJTLE
	ghYEBuSUojXOxH9TlSlXMAz+2LxT6r58yoUdxY2U8jGkzJDV9ZecHD3HxWpgEptchFH4+/3a/6X
	BmxX6Zt1odu4BznpLG0DtYgpzDj3ot6ahBXubFnG8l6HeEsa8Idsu+Q0S00tdWjlsdSXOFviinP
	niWqBYVuOOO3OUlegEVrk39rCX0z80zhmqC3C0ndvGcPPeKs/bnw9Hu+iV1qx6K2D1NKvgsJDVx
	tJ7+weP1jieCFU6g+fJ0w3e6cFWT0gzi83UhoxcQy54Vj/XdrtLwpNck2Jg8I1NkO/aulXs0Wz1
	JeIy1SSi8v12WZ9kC6DZLfG5EqSbX3TFBD9VgZhQYjj76N35fDHblQHylg/FabN0ZLPUL2askTJ
	FYys2kSuvybTXKecJUSmx+b2QgttyfQP0Qxf1VXicILRvLrqEyXDbhdEjI7JCTfjxdC4UPyt9Z9
	f1jubvfzKiOhJ58jm9ZkxCOcWxbUbEx6G4X2kdrGYIS2XLtgWRWhNNgAfejDFZzXEHsNFf7HCXd
	gibkj8gcRm5SnihFN9jhzvww3bpcWqJQ7iASsbirlaEpExlQz9i5oQjpoj1TzDr5fgm8eS75ul7
	BMlYblJarymR0GhNKM4feolT6To7abn+pSptaKPs49HhP+dz6z2lPHqkeCm3VOa38FY67CfZwEO
	tzoBTOt8U7m0a7EmqV1xxvYPt/GgFYZAI7TevWLjlVd9pZ5yFzSvGEIL04EWhHQEP6mIoxoNpA2
	O65R6c/F15zLzdsPW6A1Kvskwcr9H3aD
X-Received: by 2002:a17:907:96aa:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c59ea5fea03mr248161466b.4.1797971202300;
        Tue, 22 Dec 2026 12:26:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2c9dsm266852466b.32.2026.12.22.12.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: ernis@linux.microsoft.com
Cc: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	gregkh@linuxfoundation.org,
	kys@microsoft.com,
	stephen@networkplumber.org,
	mikelley@microsoft.com,
	shradhagupta@linux.microsoft.com,
	parri.andrea@gmail.com
Subject: Re: [PATCH v2 6/9] net: hv_netvsc: give up sub channel setup when no sub channel opened
Date: Tue, 22 Dec 2026 21:26:39 +0100
Message-ID: <20261222202639.2283650-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222125904.95118-7-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com> <20261222125904.95118-7-ernis@linux.microsoft.com>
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

On Tue, 22 Dec 2026 04:58:57 -0800, Erni Sri Satya Vennela wrote:
> Count successful OPENs separately and return -ENODEV before programming
> RSS if the host granted subchannels but none opened.

When some sub channels open and others fail, rndis_set_subchannel()
still returns 0 with num_chn counting the failed ones, whose NAPI
netvsc_sc_open() has disabled. The next MTU, channel or ring change,
suspend or link down then hangs in netvsc_wait_until_empty() with RTNL
held: napi_disable() leaves NAPI_STATE_SCHED set, and napi_synchronize()
waits for it to clear. WSL 2 users hit this, the trace is in
https://lore.kernel.org/all/20261219201701.1672758-4-julius@bairaktaris.de/

With napi_enabled from your 5/9, netvsc_wait_until_empty() can skip those
channels:

	-	if (!chn)
	+	if (!chn || !nvdev->chan_table[i].napi_enabled)
			continue;

That also covers a link down between probe and subchan_work, when the
sub channel NAPIs are added but not enabled yet.

Julius
