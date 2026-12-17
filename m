Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518497;
	b=omUI4YAHYfi9CCnB0LmBuUyIyoRqcImXxzw9QKujM4XlFgl3oM8Qh+06Cx0zam25iHVU
	 S3vgD2zvFYDrbHhX6A7FCjBOkvoD+FnV+E4OG9Orvoy69ixkFFU8ThbbrNV+BV8XkBpuk
	 rBDTOJniRFFxgTFbDTFOf7LqgtVE750TtBy3PXf0au7tIMAFPk0KawiE2YI3N3HPr5O1k
	 QTtxP/kg2HUayX8VO83ifoJ5wr3z+oLRl9bCAtLH7JGhgokoFNUnNpDL8sWslmb6CFjx2
	 PMDx+pSre4obssdX5WsjW5gwkNjfulqXCCqKNUJ4hOMsqvyEl56sjSKwUDSfmdEgj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518497;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bS78GYKzWvolRVxLVWQIFk3TjXDRrJd1+B4BFnYKE58=;
	b=x8OQuAuibZAizLFBlyYcbh9Q04SptEWz9H1Bgo6EF6KTQGaZ5s/9HwHQFTnx3jO3b9GX
	 hRk4xMmoncl3G1jzZY8wbXIcBbyRCeZzW6f39v7Rk6SmwHJOlVvyCHZARjGGtRaGbY1KV
	 1yN8fDTvggzSpnax7vlmfuElPY/4ea6Ogs8jKx2Kl4qmfIhN2gsIlgAQYX0WN3is9y1zh
	 nnI8h+9GkzBVPG6GfL5tr53c9GF0F/dKE5TcUrvgCN45/qNcp061NrSuWIA/rx5To1NZs
	 ttsrr5rOKekkNKgZN+DWjrBZiwrpcSydSZQGLvtCiLtCK7K/iixnPwEM2w5SJqF/1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=hyhvaxhjv5dtxbt4icgr3aj2qq.protonmail2 header.b=Tbjo81TY;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586B9606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586B9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=hyhvaxhjv5dtxbt4icgr3aj2qq.protonmail2 header.b=Tbjo81TY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=hyhvaxhjv5dtxbt4icgr3aj2qq.protonmail2; t=1797518493;
	x=1797777693; bh=bS78GYKzWvolRVxLVWQIFk3TjXDRrJd1+B4BFnYKE58=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Tbjo81TYZ9IFwErlWOrmorbLFqjIx/jP4BGFUeuDeKzDNPpdNXrcmZW2Zo+x6sMhY
	 nF5aFUCMvKhZhrQHbEQQ/2PXrDnU8fF/FZINZ9D5QSpZsJqJsxOy+btFL9wSqEHZfU
	 WMSgVPv/f0T1HVvNdtkCy1NKC0+g5cmAJqgV8WywOjiWP/MUAQitz68PZQEOUoxNni
	 H0Oj8PBW/T39/vC5mOTwm8H4jorRJ1rdicK3DEXmez93VMr71Y/b6u45MMKpKqCUZ7
	 Acu7TdoN9lN5yvN5YkzFdvw/T22tjVa0cO0bubmbd/NJwX/Pc58svmm5JD0O6HA/cZ
	 kkcWc5mGUOJtA==
Date: Thu, 17 Dec 2026 14:41:26 +0000
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Yury Kylulin <yury.kylulin@intel.com>, Vinicius Costa Gomes <vinicius.gomes@intel.com>, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [RFC PATCH iwl-net 2/2] igb: do not move a MAC filter to another pool
Message-ID: <179751846181.2053091.15861979562084096395@proton.me>
In-Reply-To: <179751846180.2053091.14346563811317698271@proton.me>
References: <179751846180.2053091.14346563811317698271@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 730addd478062272411bde5b641462a88d87c31d
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A VF can take the receive address entry of another pool by asking for
a MAC filter with the same address. With the MAC address of the PF,
which is always in entry 0, the PF stops receiving frames for its own
address, and the VF gets them. A VF can move the entry of a PF macvlan
address or of another VF's filter the same way. When the PF adds the
address of a VF filter to its unicast list, the entry can move from the
VF to the PF.

igb_add_mac_filter_flags() takes the first entry that is free or that
holds the same address, and writes the new queue into it. It has
reused an entry with the same address since commit 872f923c5b38 ("igb:
Allow filters to be added for the local MAC address"). This lets a
steering filter change the queue of an existing entry. The same
function also adds the filters of the PF and the VFs, and for those the
queue is the pool.

Reuse an entry of another queue only when the entry or the new filter
is a steering filter. Each pool then gets its own entry for an address
that another pool uses, as before that commit. When no entry is free,
the request fails with -ENOSPC, as for any new address. Steering
filters exist only on i210, which has no VFs. Without VFs, all other
filters use the queue of the PF, so the new condition never applies
there.

The PF still lets a trusted VF, or one whose MAC the host hasn't set,
request a filter for any valid unicast address, as such a VF may choose
its own MAC. I don't know which pools a real 82576 or I350 delivers
such a frame to. The emulated 82576 delivers it to every pool that has
an entry for the address.

An AI code review found this. AI tools wrote this patch, the test
scripts and this message, and ran the tests. The tests confirmed the
bug on an unmodified kernel, without error injection, on the 82576 that
QEMU 8.2.2 emulates (-device igb). A VF asked for a filter with the
address of the PF, once from the kernel that drives the PF and once
from a KVM guest that got the VF through vfio-pci. Receive address
register 0 then pointed to the pool of the VF, and the PF got none of
three frames sent to its address. With this patch the same test found
register 0 unchanged, and the PF got all three. For a PF macvlan
address, a filter of the other VF and a VF filter whose address the PF
added, the test checked that the first owner kept its entry and its
frames. It also covered the PF removing such an address again, a reset
of the requesting VF and a request made while all registers were in
use. No kernel selftest was run, because none covers igb SR-IOV. Not
tested on real hardware, and not on i210, which QEMU doesn't emulate.

Fixes: 872f923c5b38 ("igb: Allow filters to be added for the local MAC addr=
ess")
---
AI agents wrote this patch, its message and the test scripts, and ran
the tests. Models of other families reviewed the patch and the message.
No person has reviewed or tested it. An AI agent can't certify the DCO,
so there is no Signed-off-by. Please review the patch, and take it over
under your own name if it looks right.

Not new and not changed here: if no receive address entry is free, the
failed request still keeps its slot in the VF filter list until the VF
is reset. The patch also leaves alone an i210 case that QEMU can't
test: a unicast address can still overwrite a steering entry for the
same address.

Models used: patch, test scripts and test runs by Claude Fable 5.2.
Models used: message, test runs and rebase by Claude Opus 5.5.
Models used: review by GPT 6.3 Astra, Gemini 4 Neon and Gemini 4 Carbon.
Written with AI assistance.

 drivers/net/ethernet/intel/igb/igb_main.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethern=
et/intel/igb/igb_main.c
index a122a6d3e1ab..174da9af25c4 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -7900,10 +7900,12 @@ static void igb_set_default_mac_filter(struct igb_a=
dapter *adapter)
 /* If the filter to be added and an already existing filter express
  * the same address and address type, it should be possible to only
  * override the other configurations, for example the queue to steer
- * traffic.
+ * traffic. Without steering the queue is a pool, and one pool must not
+ * take over the entry of another.
  */
 static bool igb_mac_entry_can_be_used(const struct igb_mac_addr *entry,
-=09=09=09=09      const u8 *addr, const u8 flags)
+=09=09=09=09      const u8 *addr, const u8 queue,
+=09=09=09=09      const u8 flags)
 {
 =09if (!(entry->state & IGB_MAC_STATE_IN_USE))
 =09=09return true;
@@ -7915,6 +7917,10 @@ static bool igb_mac_entry_can_be_used(const struct i=
gb_mac_addr *entry,
 =09if (!ether_addr_equal(addr, entry->addr))
 =09=09return false;
=20
+=09if (entry->queue !=3D queue &&
+=09    !((entry->state | flags) & IGB_MAC_STATE_QUEUE_STEERING))
+=09=09return false;
+
 =09return true;
 }
=20
@@ -7941,7 +7947,7 @@ static int igb_add_mac_filter_flags(struct igb_adapte=
r *adapter,
 =09 */
 =09for (i =3D 0; i < rar_entries; i++) {
 =09=09if (!igb_mac_entry_can_be_used(&adapter->mac_table[i],
-=09=09=09=09=09       addr, flags))
+=09=09=09=09=09       addr, queue, flags))
 =09=09=09continue;
=20
 =09=09ether_addr_copy(adapter->mac_table[i].addr, addr);
--=20
2.43.0


