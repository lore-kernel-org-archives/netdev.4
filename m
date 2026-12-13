Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127818;
	b=Xs5rF/vl6w0hj93nemp3OJJsYlzgQU5JAd/wrM5HKE4shA9mEGaNTjrFZSF4UOZ/X14C
	 ch+abgYeqEMVt/qirl2IBIIIro0TdD9vPRGth0gP4VjD8a87y4ruhAsgc+FTXPhLh6c1s
	 dFviX1Z4U2lCMR4HCvlc5zJYYk/3PZEwhbizxnfc2ID/UcjIqNXDIGO5c3gqAvkUj3Wyb
	 34XU3QWTeWOLwMJ/BcbvSkL9XTaatwh0UzSRpDiE8VkUEWoWO1VVoloNuUlzm9Yi0Sdbr
	 MhvIvGLI4OzR9s3kyxbIJlS2p+lclWdgEWucOSUk2hyxI6vP8biVu9nBrXgCitawFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127818;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pguWSuCTnFRfF4SSIsm93fF5LgqkgHKFT+FN2LA6t7M=;
	b=3Mo9j0tu2qGilY19PB2FzDS/jc7ifsKc8deK7nC+fOdbT3hPvYLz/VPKFvuZiMizHGAi
	 9xNLdFAQ3RO4d1gzpyzrDLQXj5DdIViXDxCZOuMIJ+IFLxvWuHCGG0fYZWDonCB2EinYz
	 O16I7MCvquuhpWGpLRYfnbDdTO/FhJHmZPUDiwi4RgF70lu+ZWF3hLDuImYiiqcg/gupV
	 YZPwiKKpEPS+911avUUj9ZRy7HD+jbyT2CXccuK/CgbZeFaw7MYOO4UAlA/mg93Z2AnRK
	 IK0JX1gHASngQfj7SzPvuUJNpD3zqoLbqvMP5YTb8JoojFT7VrAVaI5/DfzsrdjeTvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zZNzLDBV;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE15D606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE15D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zZNzLDBV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797127815; x=1797387015;
	bh=pguWSuCTnFRfF4SSIsm93fF5LgqkgHKFT+FN2LA6t7M=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=zZNzLDBVwBnWty8V2vBYhpQtmbSVji9dYsz994p9lBfn3feoPMjJ1ESGn2CHJHVQo
	 u0BnuM+zcaeKgqxGPivtTO4B1Xjwpkz/zOjfC49XTSsWS7JwjDZjPj1qOOX8LTkj9v
	 qJvqIJgLueZrp43hz4ugn2x5b6ErwojQkluEJM1C4UOFrI6lXr8GIoutLAPx+WmHNr
	 KGeZy4MYHM3lVMt/qBZ/jU9UuyH2RynYtZ/stNOA2o+dZUdGD4P9A0zWm0hO8GaNq6
	 hmAeFUhTVo57nckjI2L1ZMOd3OdMhPN0wNpWnQt0bDiXsjp9ed6dgHJzVgVc2D8Woa
	 HgABUnUTv08sg==
Date: Sun, 13 Dec 2026 02:10:08 +0000
To: "swing.chen" <swing.chen@ugreen.com>
From: Richard DeFrese <richard.defrese@proton.me>
Cc: netdev@vger.kernel.org, hanson.wang@ugreen.com, Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vlad Banea <montrealtango@gmail.com>
Subject: Re: [RFC PATCH net] r8169: order TX completion reads after observing cur_tx
Message-ID: <20261213020948.1098190-1-richard.defrese@proton.me>
In-Reply-To: <20261204023642.2933576-1-swing.chen@ugreen.com>
References: <20261204023642.2933576-1-swing.chen@ugreen.com>
Feedback-ID: 216883557:user:proton
X-Pm-Message-ID: 79c509f6898ed9d956e1599c39731fd716b8bfd3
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

On Fri, Dec 04, 2026 at 10:36:42AM +0800, swing.chen wrote:
> RFC question: would you keep the release/acquire pairing and leave BQL
> accounting where it is?

A data point: on my board the rtl_tx() hunk alone (smp_load_acquire()
of cur_tx; xmit side and BQL accounting unchanged) removes the stall.

Setup:
- Orange Pi 5 Plus (RK3588, 4x Cortex-A76 + 4x Cortex-A55), on-board
  RTL8125B (XID 641, firmware rtl8125b-2_0.0.2 07/13/20), 1 Gbit/s.
- Rockchip vendor 6.1 kernel. Its r8169_main.c is the stable 6.1.y
  driver plus unrelated vendor changes (DT LED setup, one extra device
  ID). It has the stable backport of c71e3a5cffd5, which your vendor
  baseline lacks, and the stall happens with it.
- Load: dd of 300 MiB from an NFSv3 mount (rsize 131072), page cache
  dropped before each read, napi_defer_hard_irqs and gro_flush_timeout
  at 0 (the 6.1 default), checked before and after every read.
- Each variant loaded as a module into the same boot, in blocks of 20
  reads, block order rotated each round, 10 rounds.
- Not run on net or mainline; no kernel selftests.

Results, one boot, interleaved (stalled: reads with at least one Tx
timeout):

  variant                       reads  stalled  Tx timeouts  stale reads
  unmodified                      200      118          184            -
  rtl_tx() hunk only              200        0            0            -
  unmodified + recorder           200      112          162          162
  rtl_tx() hunk + recorder        200        0            0            0

Per round, the unmodified driver stalled in 8 to 16 of its 20 reads,
the rtl_tx() hunk in none of its 20. The rate differs from run to run
on this board (about 8% of reads in an earlier run in the same boot,
59% in this one; I do not know why), which is why the variants were
interleaved.

The recorder is the test patch below. When rtl_tx() reads opts1
without DescOwn, it does smp_rmb() and reads opts1 again. A descriptor
between dirty_tx and cur_tx only goes from owned to completed, and the
slot cannot be reused before rtl_tx() moves dirty_tx past it, which it
does only after its loop, so DescOwn on the second read means the
first read was stale. It stores the pair with a timestamp and prints
it only at a Tx timeout or at ifdown, and rtl_tx() goes on with the
first value as before. Its smp_rmb() also orders the loads after it
(tx_skb[], skb->len and the descriptor address), so in the recorder rows
only the opts1 load can be stale, and that alone gives about the same
stall rate (112 against 118 stalled reads).

In the "unmodified + recorder" run:
- each of the 162 Tx timeouts was preceded by exactly one record, for
  the entry just before the oldest pending one, 5 to 32 s earlier
  (median 5.5 s);
- every record was followed by a timeout: none was left to print when
  the interface was closed after each block;
- every record read 0x10000042, then 0xb0000042;
- at every timeout the oldest pending descriptor still had DescOwn set.

0x10000042 is a 66-byte frame with LastFrag, as rtl8169_start_xmit()
leaves the descriptor before dma_wmb(); 0xb0000042 adds the DescOwn |
FirstFrag it stores after dma_wmb() and __netdev_sent_queue(). So
rtl_tx() had loaded the new cur_tx but read opts1 from before the
DescOwn store, treated the descriptor as completed, unmapped and zeroed
it. The chip then stops at the cleared slot until the watchdog. The
first timeout of the recorder run, with its lines:

  NETDEV WATCHDOG: CPU: 5: transmit queue 0 timed out 5004 ms
  txrec: Tx timeout at 97797.440248 s: cur_tx 162127 dirty_tx 162118, oldes=
t pending entry 70 opts1 b0000042
  txrec: stale Tx descriptor read #1 at 97792.436801 s (printed at Tx timeo=
ut): entry 69 opts1 10000042 then b0000042, cpu 5

Receive keeps working and no error is counted. This is the mechanism
Hanson described in [1]; here it ends in a stall rather than the DQL
BUG (two of his four oopses were preceded by a Tx timeout, as here).

Earlier runs agree: a plain smp_rmb() before the opts1 load gave no
stall in 280 reads over two boots. With napi_defer_hard_irqs 1 and
gro_flush_timeout 20000, r8169's default since 42f66a44d837 ("r8169:
enable GRO software interrupt coalescing per default"), I saw no stall
in 55 reads: rarer, I expect, not gone.

The rtl_tx() loop and the cur_tx publish are the same on net, so this
should show it there on an arm64 board (not tried; all 162 stale reads
here were on CPU 5, a Cortex-A76, which took the NIC interrupt):

  echo 0 > /sys/class/net/<if>/napi_defer_hard_irqs
  echo 0 > /sys/class/net/<if>/gro_flush_timeout
  sync; echo 1 > /proc/sys/vm/drop_caches
  dd if=3D<file of 300 MiB or more on an NFSv3 mount with rsize=3D131072> o=
f=3D/dev/null bs=3D4M count=3D75
  cat /sys/class/net/<if>/queues/tx-0/tx_timeout

Repeat the last three lines 20 times or more. A stall shows as dd
pausing for 5 s or longer, a NETDEV WATCHDOG line in dmesg and
tx_timeout going up. The race seems to need the sends on another CPU
than the one running NAPI; the NFS client's unbound kworkers do that by
default (with the unbound workqueues and the reader confined to the NAPI
CPU I saw no stall in 80 reads).

Either fix (the acquire load, or an smp_rmb() before the opts1 load)
also orders the reads after the cur_tx load: tx_skb and skb->len in
the loop, and the BQL counters after it. __netdev_sent_queue() already
comes before the smp_wmb(), so the acquire load covers the BQL ordering
Hanson asked about without moving it. That part is from reading the
code: I have never hit the DQL BUG on this board, so I cannot say
whether the BQL move matters for your panic. As Hanson wrote in [1],
the loop condition's control dependency does not order the opts1
load; smp_wmb() pairs with an acquire (memory-barriers.txt, SMP
BARRIER PAIRING), so the acquire you already have is enough. If you
keep only that hunk, the comment could name the smp_wmb().

rtl_tx() had an rmb() in this place until a0750138704a. That commit
moved the cur_tx update behind the write barrier, but also moved the
read barrier behind the DescOwn test as dma_rmb(), after the opts1
load it had to precede (101438729d84 later removed that dma_rmb()).
So for the respin I would suggest:

  Fixes: a0750138704a ("r8169: Use dma_rmb() and dma_wmb() for DescOwn chec=
ks")
  Cc: stable@vger.kernel.org

The Sashiko review of Vlad's vector-map recheck patch pointed at the
same missing barrier [2], and Vlad offered a separate patch for it
[3], so I have Cc'd him. The rtl_tx() hunk applies cleanly on top of
his v2 (checked with git apply on net). This 6.1 driver has no
vector-map support, so what I see is not the stall his patch
addresses.

I will run the respin on this board, backported to its 6.1 kernel,
and reply to it with my Tested-by.

How this was done: I hit the stall in real use on this board and found
your and Hanson's posts while checking upstream. At my request an AI
coding agent (Claude Code) traced it to the missing barrier, wrote the
recorder, built the test kernels and modules, ran the reads on my
board and drafted this mail. I reviewed the results and the text and
will answer for them.

[1] https://lore.kernel.org/netdev/20261118141130.2694997-1-hanson.wang@ugr=
een.com/
[2] https://lore.kernel.org/netdev/179592208502.3146.8715233436463560934@ke=
rnel.org/
[3] https://lore.kernel.org/netdev/CAODTFJSonuueXOhoX6F84TgmeGeZVTB9Mu-ULvE=
ND91X742pNQ@mail.gmail.com/

Test only, not for merging: the recorder used above, against stable
v6.1.191 (the board ran the same lines in its vendor copy of the file;
only the context of the second hunk differs).

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethern=
et/realtek/r8169_main.c
index 416153b..17515fb 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -615,6 +615,19 @@ enum rtl_dash_type {
 =09RTL_DASH_EP,
 };
=20
+/* Test only: a Tx descriptor that rtl_tx() read as completed, while a sec=
ond
+ * read after smp_rmb() showed DescOwn. See rtl_txrec_check().
+ */
+struct rtl_txrec {
+=09u64 ns;=09=09/* ktime_get_ns() when seen */
+=09u32 entry;=09/* Tx ring entry */
+=09u32 first;=09/* opts1 as rtl_tx() read it */
+=09u32 again;=09/* opts1 read again after smp_rmb() */
+=09int cpu;
+};
+
+#define RTL_TXREC_N=0932
+
 struct rtl8169_private {
 =09void __iomem *mmio_addr;=09/* memory map physical address */
 =09struct pci_dev *pci_dev;
@@ -658,6 +671,11 @@ struct rtl8169_private {
 =09struct rtl_fw *rtl_fw;
=20
 =09u32 ocp_base;
+
+=09/* Test only. Last, so that the fields above keep their offsets. */
+=09struct rtl_txrec txrec[RTL_TXREC_N];
+=09unsigned int txrec_head;=09/* records written, by rtl_tx() only */
+=09unsigned int txrec_shown;=09/* records printed, see rtl_txrec_dump() */
 };
=20
 typedef void (*rtl_generic_fct)(struct rtl8169_private *tp);
@@ -4047,9 +4065,54 @@ static void rtl_reset_work(struct rtl8169_private *t=
p)
 =09rtl_hw_start(tp);
 }
=20
+/* Test only. Print the records not printed yet. Runs from the Tx watchdog=
 and
+ * from rtl8169_close(), never both at once: __dev_close_many() stops the
+ * watchdog under the Tx lock before it calls ndo_stop. rtl_tx() may add
+ * records concurrently in the first case, which can at worst garble a rec=
ord
+ * that is overwritten while printed.
+ */
+static void rtl_txrec_dump(struct rtl8169_private *tp, const char *why)
+{
+=09/* Pairs with smp_store_release() in rtl_txrec_check() */
+=09unsigned int head =3D smp_load_acquire(&tp->txrec_head);
+=09unsigned int i =3D tp->txrec_shown;
+
+=09if (head - i > RTL_TXREC_N) {
+=09=09netdev_warn(tp->dev, "txrec: %u records lost\n",
+=09=09=09    head - i - RTL_TXREC_N);
+=09=09i =3D head - RTL_TXREC_N;
+=09}
+
+=09for (; i !=3D head; i++) {
+=09=09const struct rtl_txrec *r =3D &tp->txrec[i % RTL_TXREC_N];
+=09=09u32 rem;
+=09=09u64 sec;
+
+=09=09sec =3D div_u64_rem(r->ns, NSEC_PER_SEC, &rem);
+=09=09netdev_warn(tp->dev,
+=09=09=09    "txrec: stale Tx descriptor read #%u at %llu.%06lu s (printed=
 at %s): entry %u opts1 %08x then %08x, cpu %d\n",
+=09=09=09    i + 1, sec, rem / NSEC_PER_USEC, why,
+=09=09=09    r->entry, r->first, r->again, r->cpu);
+=09}
+=09tp->txrec_shown =3D head;
+}
+
 static void rtl8169_tx_timeout(struct net_device *dev, unsigned int txqueu=
e)
 {
 =09struct rtl8169_private *tp =3D netdev_priv(dev);
+=09unsigned int dirty_tx, entry;
+=09u32 rem, opts1;
+=09u64 sec;
+
+=09sec =3D div_u64_rem(ktime_get_ns(), NSEC_PER_SEC, &rem);
+=09dirty_tx =3D READ_ONCE(tp->dirty_tx);
+=09entry =3D dirty_tx % NUM_TX_DESC;
+=09opts1 =3D le32_to_cpu(READ_ONCE(tp->TxDescArray[entry].opts1));
+
+=09netdev_warn(dev, "txrec: Tx timeout at %llu.%06lu s: cur_tx %u dirty_tx=
 %u, oldest pending entry %u opts1 %08x\n",
+=09=09    sec, rem / NSEC_PER_USEC, READ_ONCE(tp->cur_tx), dirty_tx,
+=09=09    entry, opts1);
+=09rtl_txrec_dump(tp, "Tx timeout");
=20
 =09rtl_schedule_task(tp, RTL_FLAG_TASK_TX_TIMEOUT);
 }
@@ -4457,6 +4520,39 @@ static void rtl8169_pcierr_interrupt(struct net_devi=
ce *dev)
 =09rtl_schedule_task(tp, RTL_FLAG_TASK_RESET_PENDING);
 }
=20
+/* Test only. Between dirty_tx and cur_tx a descriptor only goes from owne=
d by
+ * the chip to completed. If a descriptor that was just read without DescO=
wn
+ * shows DescOwn when read again after a read barrier, the first read retu=
rned
+ * a value from before rtl8169_start_xmit() handed the descriptor over. Re=
cord
+ * it; rtl_tx() goes on with the first value, as without this check. The
+ * barrier also orders the reads that follow (tx_skb[], the descriptor
+ * address), so with this check only opts1 can be stale.
+ */
+static void rtl_txrec_check(struct rtl8169_private *tp, unsigned int entry=
,
+=09=09=09    u32 first)
+{
+=09struct rtl_txrec *r;
+=09u32 again;
+
+=09/* Pairs with smp_wmb() before the cur_tx update in
+=09 * rtl8169_start_xmit(): the second read is ordered after the cur_tx
+=09 * load, so it sees at least what that cur_tx covers.
+=09 */
+=09smp_rmb();
+=09again =3D le32_to_cpu(READ_ONCE(tp->TxDescArray[entry].opts1));
+=09if (!(again & DescOwn))
+=09=09return;
+
+=09r =3D &tp->txrec[tp->txrec_head % RTL_TXREC_N];
+=09r->ns =3D ktime_get_ns();
+=09r->entry =3D entry;
+=09r->first =3D first;
+=09r->again =3D again;
+=09r->cpu =3D smp_processor_id();
+=09/* Publish the record before the count; pairs with rtl_txrec_dump() */
+=09smp_store_release(&tp->txrec_head, tp->txrec_head + 1);
+}
+
 static void rtl_tx(struct net_device *dev, struct rtl8169_private *tp,
 =09=09   int budget)
 {
@@ -4473,6 +4569,8 @@ static void rtl_tx(struct net_device *dev, struct rtl=
8169_private *tp,
 =09=09if (status & DescOwn)
 =09=09=09break;
=20
+=09=09rtl_txrec_check(tp, entry, status);
+
 =09=09skb =3D tp->tx_skb[entry].skb;
 =09=09rtl8169_unmap_tx_skb(tp, entry);
=20
@@ -4778,6 +4876,7 @@ static int rtl8169_close(struct net_device *dev)
=20
 =09netif_stop_queue(dev);
 =09rtl8169_down(tp);
+=09rtl_txrec_dump(tp, "close");
 =09rtl8169_rx_clear(tp);
=20
 =09cancel_work(&tp->wk.work);

