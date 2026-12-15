Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314840;
	b=Svp/0JPBaTwf9srIKZuweD5Z1jWWxo1l53uzLPjM5061SNoVXgS1KHz3RXPNJHhVl2ex
	 rFGEeuZwv7pfh8MPT9cnr+uNqJgR/Rm4ArwCHu56SozOvoVovT1mNRl1aLfcgATu6JFHx
	 PzdMBWZboyjYVu6WVJIQIVk0oAl2T9k+Xl/rMteTkdMYJo1XrSDCNJA4zllM+frSkGBXD
	 vvBNtGu0HfjdB35KJKFNbQT/4YSAQCIQ7KAwlVjAuM58n61rxLSyyf69G/7CiuKJhMw5z
	 JnNHmU3b+eZUujnVy848+2FHgoGsehx2AxC2AlSRYz2KmZrpDJnf/SbIHYqX5w13IGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314840;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=fADrjd/Fpwi1c2kje6arXgvk0l4wMJY35c1C25xT0rE=;
	b=GxiiMfS7r4keBBNuLewan/S6exsVhmrJnwFb3wCLRfSs+Vuethnmu2o8KZSMo2K4VgiZ
	 2hbY5A+WCU7xmhx65m0vnD69Lj4O1MM5Z37G5I5XwCEtJxQW2OOfcCsKXyGLdDmPCeML6
	 llDo5GZ2+rXSEPLXNKoUoe7pHpUru7VXjf5gq9viQ9UTr0kk5MJffiPS+B78dFlAdapCZ
	 EW0rZ93pyKVNhdbQu3zxaD6osjNpH3gX+XGx/v5sMG3hTb8eDj1XSa7yZAe4CJNelqL07
	 rXYM0HwWujl8XydbnoucEOkwdhilJhiJrThPG1FhJt7g6GatRqCYI7OJiI4CWdvUVYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iJNPsNpC;
	arc=none smtp.remote-ip=95.215.58.198
Received: from mta1.migadu.com (out-198.mta1.migadu.com [95.215.58.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E56606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iJNPsNpC
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kGZij08Lvxztq7Z051Jf9Oo7UrFy6NyJwP7cQZBKPsc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797314837; v=1; x=1797919637;
 b=iJNPsNpCskfYdhiccx/ov9Z9uAZgkOVLqNxEEmozFOwP5jrIT2CWk9qXV2LChEhU4VbmLhz1
 ityadEQeDLi9PUpLCECNVUSgXsgpVc47nVyKp+X/18B/T5NQJqiXrmrT7mKJNMUyYmN6S/jWFNj
 /Y5YnpWGSv975Totyucf/yLc=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 3cb5adc56636e939;
	Tue, 15 Dec 2026 06:07:17 +0000
X-Mizu-Trace-ID: 3cb5adc56636e939
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Tue, 15 Dec 2026 14:06:39 +0800
Subject: [PATCH net-next 1/3] bonding: use curr_active_slave for ignore
 updelay if available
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bond_balance_rr-v1-1-9a19f8aedac3@kylinos.cn>
References: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
In-Reply-To: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Jonathan Toppins <jon.toppins+linux@gmail.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, 
 Jay Vosburgh <jay.vosburgh@canonical.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Based on bonding.rst, 13.1, when a bonding interface has no active links,
the driver will immediately reuse the first link that goes up, even if the
updelay parameter has been specified (the updelay is ignored in this case).

For modes like balance-rr, broadcast that doesn't build or relay on
usable_slaves, the checking in bond_miimon_inspect will be ignored and
ignore_updelay will always be false.

Fix this by using curr_active_slave for balance-rr and broadcast. The
modes that relay on usable_slaves keep the same.

Fixes: f8a65ab2f3ff ("bonding: fix link recovery in mode 2 when updelay is nonzero")
Fixes: 45fc134bcfad ("bonding: do not set usable_slaves for broadcast mode")
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 drivers/net/bonding/bond_main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index e6e7a58179d7..d313126c96af 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2707,7 +2707,9 @@ static int bond_miimon_inspect(struct bonding *bond)
 	struct list_head *iter;
 	struct slave *slave;
 
-	if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP) {
+	if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP ||
+	    BOND_MODE(bond) == BOND_MODE_ROUNDROBIN ||
+	    BOND_MODE(bond) == BOND_MODE_BROADCAST) {
 		ignore_updelay = !rcu_dereference(bond->curr_active_slave);
 	} else {
 		struct bond_up_slave *usable_slaves;

-- 
2.56.0

