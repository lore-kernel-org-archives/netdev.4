Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854613;
	b=S0avW5nN01+nGiXeVbyVR9Guu6Mfeu93DImzJx4LgN59XIhVm/wRQUSx0O5qZrnsuVhP
	 sTozADikcEs+DS2Xb7xGz2SHR6E5CW9QQ/u2Mc5GIpfHyfalpkmYUSoPIesfP5dy0nPzL
	 mbDMFgEBa0A7iaaeUNnRwHdkzkPCiFsPtpQmO8fZ0Og+KtfBrhU+5j+at18t0UhRKM4QD
	 LRAu1qllUqV5Ooalusxlf7UYph2fcMLx0H/f5eVQvIWR4cETzQTwKwbj1hs9lq0LhAHFM
	 1ThALvF+DCAKI8CsAk7teeCgAKY4fg+xq1/XnfQ/2ZiWB9d5LVsMqo8oZBVgB/cb42A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OlWB6YDzZeB1FtNwSdhi8TvlDTegarLWKg22Hq1T1bU=;
	b=se4liXCdBhfbIRbsFDK0hrbhDVbuVUOSHskJhNK4/XXDZaHqer42gakAbSNwQS/wQo02
	 K7hdFnIfGnVZuUlfQ498QTTIFAGnNTRkVFOuIMTz53jbVdpjC8Bj3jUVVjkFVhKoeNgMS
	 mmegvWCwmUeFPCCB+tCZ3ZnZWD7hzLlLeD595L+B4k8uWrGH1OtMK4vuG6eafmS7e0+Sw
	 VugYkgr0x3FhdUaWQ3y/bpTkye7lGJgVWj6xiEJXQIzCRnUDAn1/pwSvTg2I8hSl3JEZc
	 +0g74gK3WndqpDG8jFKlRqiA1qorvO0JmSkxlY3hg4vvrU5TttjAbWuhpY+6InFzO0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pmkd9f19;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7973D606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 01:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7973D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pmkd9f19
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7607efdb3so80348865ad.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 17:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798854613; x=1799459413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OlWB6YDzZeB1FtNwSdhi8TvlDTegarLWKg22Hq1T1bU=;
        b=Pmkd9f19L66lj1tCTT/BtMl17N/yQ1JGRGq0CxQLY2GT1+qA5aZznlhT90hQOF+LGG
         q9IENTjJUbH/IQWkIliCcvYuoiKRddXxsIBJdQmLLYqxUpbb6BzQZXxpCCC2nyGmlnsA
         2j5ckXax2w6iAk6mFvNEJ3guSNd1jVOOgrmL4zmyHwiGsCE2wONcEYpeez014y1ZgzQM
         A1sWmsfPjJYZFX4P6TWmg0o1e56MSVIA9VNFvLTFyx/2PP6fDHlWQJGNw2v9BJN0GDBg
         tJ14au3m+IyDY7XyasRI/laLTJny0HZVcojapLymFu6TzjS4SEmqdSRSFtWcuISygZVI
         l3RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854613; x=1799459413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlWB6YDzZeB1FtNwSdhi8TvlDTegarLWKg22Hq1T1bU=;
        b=SbwV0e2V0lZyc31RWxZO0Iy9MlDQeUVHVmzC4sTrlfTolCvWbSOOXjVjEzDL0j/+if
         BKOjias428abHM8Uy+6Aph3RepSw436onj63aFMJwE0VpXuBvk+QZ4JOx074zDYsJMY1
         1POtijL9316v81LzBtkhusPlOUAQ+XHSqN5Ha4aevksZW4TETkHN+EmLlI7iwQimqbxi
         wcAoX+C0Hhr0Br+dD44r93teyuVBJTdYNKu41ZTp/LTRSTGGxGw2/bB+Bf5IVCnb7033
         Gh+SSGYFvbdLtJOBWRO2y4cCtAN8AoTSg6vs5XZ9UvB4kSyLz/MbhsuNTqLO0mBBAFfM
         3pUQ==
X-Forwarded-Encrypted: i=1; AL+hErHRCpZOzJp4QEFAnQAwCRXBmmpC45dH8Onob6lLah7FY1vhKin50OitGx8moLotZhm339ctRNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvQB5QjUPhq0OLuT4/0Wu2ujBdvZPC+mjzpcUiiHsqmrdgIWtr
	Wj8vjwqP06/QL6rhX4XcoNslrv1vRvMph9tvy2hb3KipqdUrMUiQM3yg
X-Gm-Gg: AZFdTZdAFokNvyoIAKQWKqb6/JeBEqyxJlKBIFpEwcwveIXE5Lt4sGtbpJNrTzwkzgt
	WyS0VTHSSobdgqWnLwxe3cyJp9Vovxb9vvpewgiY1SV8dCO0HooX6RHYuFLndrMXrNyyRw7jMS2
	4Uwna/SehzZR/PPmtKJCXvBpcoJneDMcG1mViPHhJttjqF4kNSwu45astWbNhszGC3Zk4MnAKqa
	6NOGG0dPMjE4MExgov/qmTB6YCz5uKz5JdM60e+eKek4d9qbbhPJ4rAnQtStVfhozbzJaz2mgrr
	AwjO8/7kdk4yh5T9pIRRU8cOhV0x8+m+aPcrh9mJnKgdCHON52zZbGjAg8ciH/D190vKPpM7Ufh
	kgTSKyr4jTj1mq+fm/J5JqGqCWtyYIdL71tyKFDhaFK+VRmVPXbx04F8pADXsaecX98SoXNK/ve
	bhjXjnCkt+2uW8SImx7mpmzLV1KQ2IkFEQsz3HIhKx5L2P0eBvU68T6aQrxFMzZV15BzgmRVvyJ
	Cyc6VXFBk4AkS4fq4iAWDGM43MZedLLsyZOH1/j6XMGuh+n4Wu0UPC6WrEG10ixfW1Mm/sRtwBl
	UkgWoRMkxdsJDY9sE6o6tnR26IJXl/Jc1TpzI6zwk1A2dAFROC5E5NY+uvt0ST7oeA==
X-Received: by 2002:a17:903:41c3:b0:2f7:6f9b:752b with SMTP id d9443c01a7336-2f77239e32bmr270281465ad.61.1798854612667;
        Fri, 01 Jan 2027 17:50:12 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm277122225ad.59.2027.01.01.17.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:50:12 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Xiang Mei <xmei5@asu.edu>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Jiri Pirko <jiri@resnulli.us>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	James Sawyer <jamessawyer@outlook.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4] net: limit the headroom that master devices take from their ports
Date: Sat,  2 Jan 2027 10:50:04 +0900
Message-ID: <20270102015004.136-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

An unprivileged user can raise needed_headroom of a network device to about
64 KiB in a user and network namespace. VLAN, macsec and batman-adv devices
add their own header to the needed_headroom of the device below, and master
devices take needed_headroom from their ports. The ports of a master can be
replaced, so the value can go around in a loop and grow each time:

 - A bridge takes the largest needed_headroom of its ports for itself, and
   passes it to netdev_set_rx_headroom() for all ports. veth copies this
   value to needed_headroom of the peer. If a VLAN device is on top of the
   peer v1 of a bridge port v0, and is itself a port of that bridge, v1 gets
   the headroom of the VLAN device. A second VLAN device on v1 starts from
   there, and the first one can be deleted. The nesting limit does not stop
   this, because the two ends of a veth pair are not upper and lower devices
   of each other. Open vSwitch passes the value on in the same way.

 - Bonds and teams copy it in netdev_compute_master_upper_features(). They
   drop it when the port leaves, but a macsec device on top keeps the old
   value. This macsec device can then be the port of a second bond, with a
   new macsec device on top, and so on.

 - Bonds also copy it in bond_setup_by_slave(), when the type of the first
   port is not Ethernet. They keep the value when adding the port fails after
   that, for example in balance-rr mode with an xfrm interface, which can not
   change its MAC address.

When needed_headroom reaches 65520, LL_RESERVED_SPACE() is 65536. The 16 bit
header offsets of an skb with this headroom wrap around to 0. The neighbour
code then calls __skb_pull() with a negative skb_network_offset(), which
moves skb->data forward by almost 4 GiB, and eth_header() writes there:

  BUG: unable to handle page fault for address: ff1100017f53fffe
  #PF: supervisor write access in kernel mode
  RIP: 0010:eth_header (net/ethernet/eth.c:86)
  Call Trace:
   neigh_resolve_output (net/core/neighbour.c:1634)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   ip_output (net/ipv4/ip_output.c:442)
   ip_push_pending_frames (net/ipv4/ip_output.c:1566)
   raw_sendmsg (net/ipv4/raw.c:666)

This takes 1260 rounds with batman-adv, about 4100 with macsec, and 16380
with VLAN.

Commit d41c79e10ccb ("vxlan: cap the headroom inherited from the lower
device") has fixed this for VXLAN, and IP tunnels were limited before, see
commit 5ae1e9922bbd ("net: ip_tunnel: prevent perpetual headroom growth").
For the other devices, limit it where bridges, Open vSwitch, bonds and teams
read the headroom of their ports. VLAN and macsec devices can not get a new
lower device, and batman-adv refuses a port that is on top of another
batman-adv device, so each loop goes through one of these places. Use 1024,
like netkit does for its configured headroom since commit a9187d012cab
("netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy"). The headroom
is only a hint: a packet that needs more is reallocated.

team_setup_by_port() copies the value as well. There is no loop through it
now, because netdev_compute_master_upper_features() runs after it, but limit
it like in bond_setup_by_slave().

Fixes: 163e529200af ("veth: implement ndo_set_rx_headroom")
Fixes: f32f19339596 ("bonding: set dev->needed_headroom in bond_setup_by_slave()")
Fixes: 28098defc79f ("net: add a common function to compute features for upper devices")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v4:
 - Also limit the headroom that bonds and teams copy from their ports in
   netdev_compute_master_upper_features(). With v3 it could still grow to
   65520 through two bonds and macsec (James Sawyer)
 - Also limit it in bond_setup_by_slave(). I found this loop while testing the
   first one. A pending patch for xfrm interfaces would close it as well, but
   limit the copy in the bond too:
   https://lore.kernel.org/netdev/20261218065711.483203-1-xmei5@asu.edu/
 - Add a helper for this, because there are four places now
 - Decode the trace
v3: https://lore.kernel.org/netdev/20270101012023.660-1-sbfmt06@gmail.com/
 - Use 1024 instead of 512, like netkit (Nikolay)
 - Move the note about the AI assistant below the ---
v2: https://lore.kernel.org/netdev/20261230225000.966-1-sbfmt06@gmail.com/
 - Limit the value where it is read from the ports, instead of in
   netdev_set_rx_headroom(). With v1 a bridge still kept the full value for
   itself, and the loop worked without veth (Sashiko)
 - Describe VLAN, macsec and batman-adv. The loops with VXLAN, also the one with
   xfrm interfaces from the review of v1, are fixed by d41c79e10ccb meanwhile
v1: https://lore.kernel.org/netdev/20261228135936.1576-1-sbfmt06@gmail.com/

needed_tailroom can grow through bonds and teams in the same way. I left it
alone: it only makes the allocation larger, no 16 bit offset depends on it.

The reproducers are not posted, I can send them to the maintainers.

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU on x86-64, also with KASAN. With
v3, the two bond loops reach 65520 and a ping crashes the kernel with the trace
above. With v4, needed_headroom stops at 1024 plus the header of one device, in
these two loops and in those with teams, bridges, veth, batman-adv and Open
vSwitch. Pings and TCP transfers over bridge, veth, VLAN, VXLAN and bonds with
veth and GRE ports work as before, and bonds and teams take the same value as
before from VLAN, GRE and gretap ports.

 drivers/net/bonding/bond_main.c |  2 +-
 drivers/net/team/team_core.c    |  2 +-
 include/linux/netdevice.h       | 15 ++++++++++++++-
 net/core/dev.c                  |  2 +-
 4 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 6692583044c..4eec94f04a1 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1569,7 +1569,7 @@ static void bond_setup_by_slave(struct net_device *bond_dev,
 
 	bond_dev->type		    = slave_dev->type;
 	bond_dev->hard_header_len   = slave_dev->hard_header_len;
-	bond_dev->needed_headroom   = slave_dev->needed_headroom;
+	bond_dev->needed_headroom   = netdev_get_port_headroom(slave_dev);
 	bond_dev->addr_len	    = slave_dev->addr_len;
 
 	memcpy(bond_dev->broadcast, slave_dev->broadcast,
diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index fb8ac43f442..748a960860f 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -2339,7 +2339,7 @@ static void team_setup_by_port(struct net_device *dev,
 				  &team_header_ops : NULL;
 	dev->type = port_dev->type;
 	dev->hard_header_len = port_dev->hard_header_len;
-	dev->needed_headroom = port_dev->needed_headroom;
+	dev->needed_headroom = netdev_get_port_headroom(port_dev);
 	dev->addr_len = port_dev->addr_len;
 	dev->mtu = port_dev->mtu;
 	memcpy(dev->broadcast, port_dev->broadcast, port_dev->addr_len);
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index fa95ce92fab..b640cb41dc5 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -2788,12 +2788,25 @@ struct netdev_queue *netdev_core_pick_tx(struct net_device *dev,
 					 struct sk_buff *skb,
 					 struct net_device *sb_dev);
 
+/* The headroom is only a hint that saves reallocations. A master device takes
+ * it from its ports, can pass it on to other ports, and devices on top of these
+ * add to it. Limit it, so that it does not grow every time it is passed on,
+ * until the 16 bit header offsets in struct sk_buff overflow.
+ */
+#define NETDEV_MAX_FWD_HEADROOM	1024
+
+/* returns the headroom that a master device needs to send to this port */
+static inline unsigned short netdev_get_port_headroom(const struct net_device *dev)
+{
+	return min(dev->needed_headroom, NETDEV_MAX_FWD_HEADROOM);
+}
+
 /* returns the headroom that the master device needs to take in account
  * when forwarding to this dev
  */
 static inline unsigned netdev_get_fwd_headroom(struct net_device *dev)
 {
-	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : dev->needed_headroom;
+	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : netdev_get_port_headroom(dev);
 }
 
 static inline void netdev_set_rx_headroom(struct net_device *dev, int new_hr)
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415e..ea1127ee884 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -13436,7 +13436,7 @@ void netdev_compute_master_upper_features(struct net_device *dev, bool update_he
 
 		if (update_header) {
 			max_header_len = max(max_header_len, lower_dev->hard_header_len);
-			max_headroom = max(max_headroom, lower_dev->needed_headroom);
+			max_headroom = max(max_headroom, netdev_get_port_headroom(lower_dev));
 			max_tailroom = max(max_tailroom, lower_dev->needed_tailroom);
 		}
 
-- 
2.43.0

