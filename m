Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466527;
	b=dZbWYqz/3Y726bq6MlQ8Ki7qLwPgApo37TIQ0i3D1o3BE+X0JE5N+PgZ3FHNRYTJci2y
	 wKfs9/zxhM3bO8qyigmz+Z3iUu8exchs9ByPTLewmMVffCa7INbfMJDN0VUR6L7YIKVhb
	 6MqlgkphSIMoge9HBJdchezb4tnao3n1EaDVcTKjogOy6sEY1ntmSZq21JXPIBCA8538E
	 OFRORiEXNzHqBQP2gFOSnLYGfCD5Q1KDG+s7DW3ZkBSXJre5HHqpI+8gpLZp89gIi6cvC
	 Oq3M69Ojn/HsDeyQEWuJ/25bgt/9jZ3sbLSY8SDrOpPgYwKkUPaLv1vE2Nx1hAUEbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z1iD+TCa5f3ROzq9F7QitR8XfgQ+XENWdfZ3e7C5eH8=;
	b=C4714zpdZLJvmNySXPX+GUmp/wB5TB7HvxBqPecAX1G6kJjUx13tsunkmjnoZqNS/aL8
	 YGfqEUFKW6/aedp1oNXuq7usf6CMBd/pNzdWhvvQ57UO664exEQAHZGu222Zff8YkMwK3
	 Du4AAADXg0vbLQpBYebCEE5XkutwYJaIvHyJ4IpDfi0RPKhe8MQq3QDBejn/5OB+kWmp+
	 tvqhYFLQo3dWuG4axW+bVjNFrbqoqWCcSMuYRjg5ovQfLiZNeXnuj0t++rJNlmxJpGySE
	 Pwv1MFICjHdwPgZBEZDYn0wXSQB+oQSLkpCBPLK/WesBGVWU9iYEnjlm2F7w3gvPfEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=m6Bl8OpO;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2032606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2032606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=m6Bl8OpO
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b6202bd026so99477c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466526; x=1798071326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z1iD+TCa5f3ROzq9F7QitR8XfgQ+XENWdfZ3e7C5eH8=;
        b=m6Bl8OpOdUcCa+FxEkdiDl4mhAxNi+bBvsyp3y3eUHfJrizR1lI65TnTbiz6+fuD5W
         9sYdq+GEPd0t/BGZIPW64/r6mBLA1MXWFl2axuqJX4NJevt3Y5xjRDaU4pHQtyFzV4A8
         sN3mgSak46YZYO+2rVVO1h+2bMx1hT1PmIiQDCpYkpBHg5AQhUOL0ohC34lzLr6vlD+I
         Q7ExJe3bLIKQ0bECnSpXLSgtLpWjZ8GCv2GCvRKypnOxuSyKFrDgYBKQKTwU0J0Qa39o
         DpSiM9LMjh5dkSFtiB3REplwxVGhLB746fqj199YiyYUESvWup1A6064137NCb5yW043
         6bDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466526; x=1798071326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1iD+TCa5f3ROzq9F7QitR8XfgQ+XENWdfZ3e7C5eH8=;
        b=SAVozTQJbMtK2FagYdBtikq7D5/W/G/OeYGchbf6spuuqy7kKqq9RsCRsMnl3UdVgv
         tpTsYicDFKTC/pdjrCfejP5fDmWimwEEfl3XH0X/l2umXJmrxmjn+FnYL9DyC9bcANk5
         b0fkPzLl/06k1047nKdGx/ZZH319OiU2E5e+dqQOd2+IG0FCoFWZ7iGhfd53ua7UC5Tg
         VnY5rgy/tAAO9gM2dg/8nHs2UhuxYtcD+d//JQcFm6zWferBJP/Ln66yWHpK9D6Vavg9
         rzmDmMqOhu2m1zsJRcBzznqLMgPNCA8XXA97v8bGXnZBhO4cYyHgJHVviupFXUY3zIRh
         B59w==
X-Forwarded-Encrypted: i=1; AL+hErGoOqqXcSHr/ojbDMUmvW5JLXmIzJWuOJ3LC+vIsnZVfLna98qwYWELEfnDtatdhDOK+xmkR80=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYc93sN6CgehzwdNpsbBINM1eial9QVEye+SibVJiMlugr5+si
	qWRJQTFfE376VC2J35fmkw95pTsoxIwzkCBp0e7pytgaglGfntXMWsUaIG+78vM5FtHe
X-Gm-Gg: AZFdTZd8fhHDB10QYdtToNCxNEwHedT+ZPpjwL7kRiSrgSpAL5BXxxm/6WjfTZi2h5Y
	/lzU7aZgpF5rUNONld1kZ6P61oUg5TR8FgRyoiooTCPtdHUSSFbeAsVcb8qEerwr6eg3afY85iW
	9AkGbNUAYXEv9IWfRDOlm3D7EPEXdghnkvo2Jfey2/IT9W2NODVWXHw1LtPL0h8eMu+pdOMkQUZ
	Uq/1JPqgWqcejYWyyoI+ucoDzAFEEe++4UaOl9ZqJNUrR2PUWYcR+HTCHzHplmpws7EKX3kSKJB
	M1gjTfzO498kBVbO3CoUwfiXuVuTs9/6Tk1TS7Z5fhCVwbUO0Z/lphKBsTw2Q59boTmfujSh6Hc
	XFvbDIT77F/UpHkmtiBeksE+xj4QHnh7lY47dS1VhvjM2Oi/FiqCT1t+Xa6xMUJGAk1Vnp5eQmd
	42fjI/S74r4RDsc1dx24y7kAoaZ5DCn4SA2CGY+2IAWMtcXRnkHycGWH8ssGUHhDaRrev7b9rSy
	bVQHTGfIBI7NxrK6pj510VAz6Nv9CLO7DgW/F+8J+GljwoAcP2+cKBhfMSGxTZ02PNggwmjQISi
	FO9MpQ7er7a/fQrlotN01gEIb8uCpo05w5xYOBlsccb3fuk7qboZKiGQPoTtfHWPZybEW/xNVan
	El9IvS0GQMNwEeZkU783arxIM9t2DyWQEt3dEvcDNkD6gpDBzLJrM/NAgZgnN+tHojMMJmpoXrN
	yiRZOU7bx7EJrRxrEc4ompq5liH27rsd5u
X-Received: by 2002:a05:7023:ce2:20b0:1b3:a8fc:6306 with SMTP id a92af1059eb24-1bad0169b56mr1581554c88.6.1797466525694;
        Wed, 16 Dec 2026 16:15:25 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:25 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v3 0/3] vsock: fix receive queue counts above INT_MAX
Date: Thu, 17 Dec 2026 09:13:27 +0900
Message-ID: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

A virtio vsock stream can queue more than INT_MAX bytes. Return 1
for a positive count in vsock_connectible_wait_data() and clamp the
SIOCINQ result to INT_MAX. Add a regression test for both fixes.

Changes since v2

Patches 1 and 2 are unchanged. Move the test into vsock_test.c and
reuse vsock_bind_try(). Run it for any peer CID and describe client
loopback in the test name and README. Pause between SIOCINQ retries
and allow time for a full client wait between progress updates.
Explain how the shared test runner reports a skip at run time.

I tested this in a 6 GiB x86-64 QEMU/KVM guest based on net 8c702ac3974b.
With only patch 1, SIOCINQ reported a negative count. With only patch 2
or neither fix, MSG_PEEK returned -2147483647. With both fixes, the
test passed for peer CIDs 1, 2 and 3. It skipped under a 2 GiB limit
on the client cgroup or its parent. It also passed with the delays
that reproduced the v2 server timeout.

Codex assisted with the changes, VM tests and editing. Claude Fable
5.2 helped draft the original descriptions. I used Claude Opus 5.5 for
initial v3 drafts based on review comments and VM test results.

Previous versions
https://lore.kernel.org/netdev/20261215201143.1215653-1-ryosuke@ikotaslabs.com/
https://lore.kernel.org/netdev/CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com/
https://lore.kernel.org/netdev/cover.1796693971.git.ryosuke@ikotaslabs.com/

 net/vmw_vsock/af_vsock.c         |   6 +-
 tools/testing/vsock/README       |   7 +
 tools/testing/vsock/control.c    |   9 +-
 tools/testing/vsock/control.h    |   1 +
 tools/testing/vsock/util.c       |   5 +
 tools/testing/vsock/util.h       |   2 +
 tools/testing/vsock/vsock_test.c | 374 +++++++++++++++++++++++++++++++
 7 files changed, 399 insertions(+), 5 deletions(-)
