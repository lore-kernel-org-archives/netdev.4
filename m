Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089047;
	b=DW8qs14LkXoxMv1ieDuYaksbiX69uzVbxYy5YBf6wr9zdyI6mrI4GhjvI/+Myai+/t3y
	 qkvx+/uanrgzI+zc+vwZm2zaRjMW85pUms//tsx4NwQVw+l9Y0XsavA/F6aJBwdNExG79
	 Tz2q2vfTy6THS3ER3P+V7KlnnW69P1rF3OiNIdBdUWSocK4jW8JBLxC2MqH/lgzq1+LFV
	 2scMCYfjVNn+ZzE+lcVUDBBUyatvvj+uz/yxQOIYTRDm8sRIOVwvBQOs79rE+RNLfCEGu
	 sb/P9kV1Hx65RGyV3/wq+HOmy4anWSIvcC63KvSDG/CiVvj7ZE8tVOBQqn4aqd3xVYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
	b=Tz1yui+9EIo+D96rh/Yk8tf0po3fTqqWtnoPRcgBor+6UBzRc2qWon9rbzbqvbzKEXhX
	 EaS8mBiH7PzySXQOqR3KdL8WOJ2tWnHUcTlVdsw8OKESGDKQVVu1V2QiImfhT+DkorHHN
	 Z/LXpxzMofmjCycNGerzkvhRbzvOkvzXKFEobGNrIOzrD9SyoR1shEcYqHTMlmyinx6fg
	 IKfPZ7A0uu9004wAoJyDn1wp8G9AsMluFte5OVMM5ze5Kfud1dkvCsVRTft5UsIMpHbPg
	 csLfwiyWM0xbNl3QGU5XKeE7LgYGmagsvJtwT5frvU/7AD3oUcTA6SoNK+o0LLvvOwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="WB/k10Mj";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CD6606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CD6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WB/k10Mj
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1771044a12.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797089045; x=1797693845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
        b=WB/k10Mjd2WSiHcbtM0KESDjzWoxgdiFVhRoBfJw77Uk17E/vM7caHYnZeYfp8dZVP
         LTUyyrtaybmaMBdT9as+i7POpoYrdepKTXvJwknLsVJM1iloAVeL/OF1RVtv6JDCZb3K
         S+PeteMAAUjB31MNroVMiTt6NZBMupSp2WugIN+h+70S2d8Gybo4r3TYjyYrmasuowyt
         jg7unrfl7K7VX3Hlr2IAnRL4bZT/OMrlldSfd2vswxZcAzfMnlcVsZZvynEKt8GMLoNu
         g3asETc2BoF0r+tGkwebqelTG7lMptUELn+JejGWrmKr/ktPxKgL6NrhyoEnZnGhUZP+
         3Jsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089045; x=1797693845;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
        b=NjNmddBXbrasCOD3uHrgLbVNEuiHeaBtyiNRJm2ecBilyHm/o2WuPe3zKPguBprXy1
         kyy3uvIubgt2l3fpniANcmvxgpflOsA0kXsFx5Zv6z9Vw2+oHEaKwTQaZOMU7c2ScXw0
         a2D+pdnf8o2YXnZ8dOK0yFsXsdHi/8HjUe/pCdL6hsBQ3QBrbyFcxTnI/qHfFm8xThQz
         GLfmiljDptmIafNTyMOz/49PTZDBnOBgsmxXuDjtGTuidBgpUBY3c+ka3BQFHUeMz4sM
         sK2pWLdQ12b+Ch8J3BaZt7/aWSJuTXDTw55bsY0EMLcggYtcrk47YPFsjtWwv2MlxcyS
         Tsqw==
X-Forwarded-Encrypted: i=1; AL+hErElq940WkgSsoCGjqehuhmLtmot+qj/R+TY1O/pg7URPrHp5AjQJTJ7Z7YyrmCnmgcEQfow80E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc4iwHUkPvbwWay0bWQ+2ap59IDdqJPCcy976Y6c2KIZMSNMmQ
	wHhNVS9WrdBZB6Mggi2mUidswb9E9gOUlOmD3S8JAhQLO/zMJgBBAPGzoRkjiRunjQ==
X-Gm-Gg: AZFdTZeUii5rb3Y3tYTyPI8f4UgaApwT2ORZM9kOAIhIUh//owHFOg/eyivzsbqQnsk
	PchqRMcCTw2lfCwpjZDxiUmrc2yqSW1/kYDzplNLR/u5tcrgC6Qx9A0obPEk7sYBEQ668TW0PR2
	cKkxBcj/kT6I9j06Aa2eYzxziVQOxiYxY3Z8LSblY2R9JIS/nVkEZ0EZOcjjYAry/Kq2JBdoiyt
	1z4QqjAqEE5fSZg1SLMdQJ3inw1HLRei1VD6mrdwCdcVHWfkV4yyavsZWdKZfZhqfTnaAIrU2Vy
	BufF+KPc53tkyFrYzM9kVQakKQtLBFWYkKEc+dhH7CRL1mQhzNqHA8tWnzzHurPviIKHMmrCLJ2
	va3h8NOZgutM1wKIfLEeuciYQZS8B0ddiJNMgN8OoynboEbjL9WboG5Oan9uCpdWGdezSNsNK7H
	J4ZczovbZ6xfB2fEjZSah13AoN05RoUElKiX0rT1qbvkXdJemlxUqpEiCFxK5GqNRVm/3iksbkr
	M9rh6QmPif7cjuz46eNDiqQjAoe09FMow3attX3JcMrfYXoxcpJbVC/TXNsSyhJF5uq+nnXkbkc
	gn/azyMv9y06WuotCK7DfXtSN36EXXQ1GkpjHsr90n7XtRapyn9tuA9epPyYihgl6s2HE6GGBvc
	n+/3i4RkOEQIVIaWs+Hjaj6dpq1bAqBYeBh2IQtb7HSBevSswPWAeGSBNa7LZDKvUcSStsTKuOW
	DLUu5pf+EnkurQLvPiHkxbVqtsvDIIGEZsrM74n/M3mtRtgdpreIti4u3yQo0Hj2csxvEf8RWu6
	nJoBnhr5LZh8DLW+ZK/fYmy8b+Qcd6PPn1V/EyMu3fNXh+dU/fTXSWUNkY9JA8SLyjppjG0wvXj
	WhNwfafakWA747Izrzum8CMheLzBzIfnQQY8Km3rwg==
X-Received: by 2002:a05:6938:e042:20b0:c55:5121:cc31 with SMTP id a640c23a62f3a-c55e96a5087mr117782866b.13.1797089044959;
        Sat, 12 Dec 2026 07:24:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a69sm199273766b.6.2026.12.12.07.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:24:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	qingfang.deng@linux.dev,
	gnault@redhat.com,
	bigeasy@linutronix.de,
	26031212468@stu.xidian.edu.cn,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/3] ppp: transmit data frames without the unit and channel locks
Date: Sat, 12 Dec 2026 16:24:03 +0100
Message-ID: <20261212152403.1186542-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605359638.3146.9210576638379871377@kernel.org>
References: <20261129144319.1489366-2-julius@bairaktaris.de> <179605359638.3146.9210576638379871377@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 15:46:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can ppp_xmit_lockless() see a channel that ppp_unregister_channel()
> has already torn down?

Yes, while PPPIOCDISCONN or PPPIOCCONNECT races the unregister. That
window is the one the cover letter names, and "ppp: serialize channel
operations with unregister" closes it:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

There the unregister holds chan_sem, which both ioctls take, across
its disconnect and the clear of pch->chan.

In a KASAN guest with a delay added in ppp_disconnect_channel() after
pch->ppp is cleared, closing the PPPoE socket during PPPIOCDISCONN under
UDP load oopses on chan->lockless_xmit without that patch, and five
rounds run without a report with it.

> The locked path survives both, because ppp_push() checks pch->chan for
> NULL under downl and drops the frame.

It does not on net-next: ppp_push() takes downl and dereferences
pch->chan without a NULL check, which is the crash that patch fixes for
the locked path.

Julius
