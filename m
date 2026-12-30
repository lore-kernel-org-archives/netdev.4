Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657302;
	b=JcVRIHhRItlyi1ktDVm8KrbVisYUHMXs9opyX7CpTUgCGZBD0FLeCByAHVn1qJ5D5SB1
	 1jkfhfP9xC3i1MqHHIq4r/uKnLNz15VrDdSBROn2g35gNoly59v5GhAIW/Jxzxx41A8pE
	 25aXUNKeRj3Qe5BMjKZXcbr1kqjkO5qtUo1QtKwnMDtJP1dC/YpA8QlO5xwRdhkZzxDDg
	 LcDzjlKZiwb6x9J+EQx13JiG04TViJmMgz6vt8vY/boaag8v8OkqPQQ6jE8Omyu/xdLYl
	 p1Z5xPUbO94cz6GrcpD02YFHnDGohzwRPGSZPUPOQyJJhWAzqOuuptPlE0r9Zn9p4rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0Gsjwr8H9Kp/xri2IPDWXSa/XCTG9HTTyrIWU0vdyjs=;
	b=qBQBJWsvhVc5ZeXviREyegv5uOEdpLJeVMuMi/XLuwMnyj97qdzen48c7ytMh90Bj9EK
	 vJXsFefwn/zG+TEu97A6DBWyrvQ6PKTlbW1nwQvvWNZFydoNfVyMaFQ8cwHzVNOn0myVm
	 TFT+ep2boPPBtyU0UVNT4dUlqrooEnHTXcUA3Dip3gdcgfNdtY51RZ6JP0r68FdCLcMsn
	 QwnCkmrkBIe4/qoSg+vqu08f6+f3IwigwLsOLI2c0hNXjIqTFOLzPy5tzKcru4HmRYu9P
	 nLSqegjlJ2V5MlH4wMWzi5B7jcZYLomCATAHNBTHSNQ4HyrjGImHK4KdUdyCoNhLn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHcxzriE;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A10606A688
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A10606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHcxzriE
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-926556efd5eso93627196d6.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798657300; x=1799262100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Gsjwr8H9Kp/xri2IPDWXSa/XCTG9HTTyrIWU0vdyjs=;
        b=SHcxzriEWhfqOOOAvARzwFx8EOLGwP4hncghU3BcgTHMgcJZejdrf0eBXjsnno6oWQ
         rhL/aUJ4CB1fPVVlPLQFSVW9YsJd7YWKh5ypYm1El8xynxJubjwitjOZSBHIpXAq3gRY
         5CQK48AmbZoEL9X30fzaX5G6NVWWDM27TnwaWLZU5M04x/y9EGvSGPbR0JD6qVRKcygd
         YCdm42Iij8SIAccaRcLfeBq0fHLci6Zf9OlDfFC/wBue2p8gOvqBidHYultb88kkKVa5
         7w1nj6Preg/v7Gk7/1REoCBlJT1GtlHKZVQ9zHbnBv89bG84oDzuu5ZhrZSPJpK9syHb
         nkQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657300; x=1799262100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Gsjwr8H9Kp/xri2IPDWXSa/XCTG9HTTyrIWU0vdyjs=;
        b=v4ZSiOChSYtRv1L23KCF8rX1yEK1UsoisKeoMaBox9dp3C/PeHkWnJ6iqTUf545Swd
         12BonwmJAco/4yEh9TcYd6CkF7dJaYgG3e38GwSavZbZsuiGOEYduUfUhvVG/0qteGQm
         eAI/GUbolmhJQdGd1x81xph1CjnJjH7LKs2Hayi7wGfLpcDd0r+4hsAMtSGVSVAv4xFD
         Eju5Bn826hCj6qNsgtNbadtSKdrT3ssSt2L5FG+a2StWCW5xFqhgU1rPP/a5ddRoutu+
         EUWQIjDyT31lM1uPcYS/3tJEJNWZ/dNB/ai3Nf/3L6RHwUSLGBhyxef1t1OmkrZsC7rR
         MfSw==
X-Gm-Message-State: AB4q+uGgywrGgegYLO579pSCUzcKf1aJ/iDpINMS5rECGEI8OJdGsySk
	ZR9RwfcmdyFqfeuZRkb6YpO06eL+h9b9bFnG99tWc+aqpjFvvnGqmbWfkM4H
X-Gm-Gg: AZFdTZfSipiXt/dqlSwx7T5Qdqn0fyLQ2VHWJX8sCp6jIOLtDDfhNnCbCkRoqvibFd3
	DczHMSMbT5H5xksTrAWseeyj/5moTxzuASrci6YG6c3IUX0zkcqinoHpqsl6wkSKCNCXTU66j+i
	1eUOjiurZu3Taa0zlt/b5rB2JdTmNwiI8RUr+fanlHgMJFhMGppx71sFMjy7bLajZRx4yqNv5WL
	dyAEhxhbl4kn4NcfhGG4vNs7pqKCn4XCxgAfpAKBDDbCf0+ifmUI0DTkzDxsb52s3+7GP985V95
	lQJcWsydjGq2QPbW1bkDw56xVkTaMMpSeu2SgoFbQsc5Wq+9OkJ7dCxmXGdm0J6HZ4Y4YzJm8+x
	jZ/xcwKA9XlAY8BZdwib/V5ZT/oU0KejSGjppWLpIYKBWTDYf9LqeNy6syPa1jekWfHOUmrmBeA
	5dIZXIrAvXx5V9FTMzJCkRewxiLJhEZo+rbCIC5ZLMmNbK1f3IL/xaMjTdvdTHnuWS0GtbrbgYo
	K4dXpL2rjwUiA0+4OO3hFPYqPc8PhRKj2xLMuVW4zLsIoTySCoXs5T3mHWJ4IBReuXWFIsgHf0F
	NJ7X5itvhUfdX9x4CWKd13r3j6R7IUEHzhtMvFW/Z1MFbwNYbN4DJqeUVmci3NnqH5Gel4xGzPh
	yh2C+exlaIXVdOA0VP3JfS+2xGB+m4CUxtCHgXvzHqiB5wwVKWQjwL36nwtyazNfb6QxROvBD9V
	Kd+V1kVLe+k6oj
X-Received: by 2002:a05:6214:29ce:b0:926:95f6:32c5 with SMTP id 6a1803df08f44-92695f63604mr99875076d6.14.1798657300439;
        Wed, 30 Dec 2026 11:01:40 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265ac3a891sm169852066d6.35.2026.12.30.11.01.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 11:01:40 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: netdev@vger.kernel.org
Cc: jv@jvosburgh.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] bonding: wait for RCU grace period on registration failure
Date: Wed, 30 Dec 2026 14:01:35 -0500
Message-ID: <20261230190135.11442-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

bond_init() adds the bond to bn->dev_list. If register_netdevice() fails
after that, for example because the requested ifindex is in use,
bond_uninit() unlinks the bond with list_del_rcu() and the caller frees
the net_device at once. bonding_show_bonds() walks the list under
rcu_read_lock() only and can still be using that bond:

  CPU 0                             CPU 1
  -----                             -----
  register_netdevice()
    bond_init()
      list_add_tail_rcu()
                                    bonding_show_bonds()
                                      rcu_read_lock()
                                      // finds the bond
    dev_index_reserve() // -EBUSY
    bond_uninit()
      list_del_rcu()
  free_netdev()
    kvfree()
                                      bond->dev->name // UAF
                                      bond->bond_list.next // UAF

On a normal unregister, unregister_netdevice_many_notify() calls
synchronize_net() after ndo_uninit(). Do the same in bond_uninit() when
the registration fails.

Found by fuzzing and confirmed by code inspection. An unprivileged user
can trigger it in a user namespace. The KASAN report below is from a
separate reproducer, which hits the race four times in 80 seconds
without any added delay. The same run is clean with the patch.

  BUG: KASAN: slab-use-after-free in bonding_show_bonds+0x142/0x170
  Read of size 8 at addr ffff888012438ae8 by task python3/250
  Call Trace:
   bonding_show_bonds+0x142/0x170
   sysfs_kf_seq_show+0x291/0x4a0
   seq_read_iter+0x401/0x1190
   vfs_read+0x6e6/0xa20
   ksys_read+0xfc/0x1d0
  Allocated by task 3167:
   alloc_netdev_mqs+0x83/0x11c0
   rtnl_create_link+0xaa8/0xe30
   rtnl_newlink+0xb4a/0x1fd0
  Freed by task 3167:
   kfree+0x204/0x410
   rtnl_newlink+0x175a/0x1fd0
   rtnetlink_rcv_msg+0x735/0xa40

bond-lladdr-target.sh, bond-arp-interval-causes-panic.sh,
mode-1-recovery-updelay.sh, dev_addr_lists.sh and
bond-eth-type-change.sh give the same results with and without the
patch. The last two report failures on both kernels, because the test
kernel has no macvlan and nlmon.

The analysis, the fix, the reproducer and this changelog were made with
AI assistance.

Fixes: 6c5d17143fa4 ("bonding: no longer use RTNL in bonding_show_bonds()")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 drivers/net/bonding/bond_main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 6692583044c9..bcbd0a29c57b 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -6174,6 +6174,13 @@ static void bond_uninit(struct net_device *bond_dev)
 
 	list_del_rcu(&bond->bond_list);
 
+	/* unregister_netdevice_many_notify() waits for RCU readers after
+	 * ndo_uninit. The error path of register_netdevice() does not, and
+	 * its caller frees the device right away.
+	 */
+	if (bond_dev->reg_state != NETREG_UNREGISTERING)
+		synchronize_net();
+
 	bond_debug_unregister(bond);
 }
 

base-commit: 750d641b34bd02d1cf4d6c57919585f72db142d2
-- 
2.47.1

