Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256838;
	b=1ma7lT92nXfibr6MT+4W7uSYi8pdzM7FJTc1qLLWVRwGN6rHHXNbK+oADIq1fjUDoj7K
	 atL6kzUvBxi4Vh7ee5pz3NttfEYpSb8wfILjAhiE+lppjU9cVIYKcprRGYKo7/xjOO5vu
	 0/SFYbJ0HWKmNXaxeZ3Y2jYij3O5UvF7oDaUCfmzxYWj3DaP3CODklxm3RXTPF7fWYbws
	 X7GXFlTVypz8flURIqTfR4l6HLbbYbpaM8L/ccxpYQreQHoRyov0jdPCcM8eoPSaXan7H
	 ueqq+EbJ+ystVwwfoeWTId7PTjGmL+Gt2IYm0AMsg1aZP4CXRqeh/U0TP7pCpAprinQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256838;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mz2sZg0+swqtcLqNNPUejlMJgkThckcCRZpinv/l0Kw=;
	b=EKIXyJgmqo5jv7bnoAlxB01Nnbm003u5zpC1XCZYRa5cTdRupYdYiMkWawvdYi+l/YM/
	 M84sV7HvkA4nbehhyqJrxBmXwzV/MKZrABi4Np4DH76biX8W188UDjvUvfJPFmgIDzb6Z
	 9aNfGFMyHMJV798FGx2iwr60FRO+tD6zNFBm33s3NoUYnnchbA8xuzCwgYNFYRe/FXrhZ
	 yMq/dUR8WoAYLkQTx7TND/SOZmK+KJ0USchnL6nxq36KqoC9RiJIqUwf/j/lpRiN+24Rq
	 p2f+1qOZMbb+UEz+4EQ9VIZJ25QLZkwHPVAQ99zVIsumZB4B8n9VScVUxCin7BzCB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GMC3+6uh;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE72606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE72606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GMC3+6uh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797256833; bh=mz2sZg0+swqtcLqNNPUejlMJgkThckcCRZpinv/l0Kw=;
	h=From:To:Cc:Subject:Date;
	b=GMC3+6uh8lhHZhsnN5hnSjdGbiqXRdLPlMMcZ/Ts3Y1EvIdjoLosoIMGR2hh9fQkH
	 yRnPy4wtpSX10bDcli25xoezJwNuIGztnEPfnJeG8duJqYob0eDbHsJs0ctwnFj0Mi
	 Qu/KcIJbc7LI4I1G5xtIL6ffbrbNZiLHWlvMkj/k=
Received: from time-VMware-Virtual-Platform.localdomain ([121.231.158.254])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 1DA220C; Mon, 14 Dec 2026 22:00:29 +0800
X-QQ-mid: xmsmtpt1797256829ti272aqpo
Message-ID: <tencent_9AD5E4DCBA188B080FFC2B6AE25FF8BDFB0A@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JuO0/fIa2ZELilxcxe729nzV9c5IbBb//SIkZ05MflCN7w7CJ9U4
	 ZcEzPpD1lZbpw1h5tkNC4BSQ4+Pfk28G34tyEnzJ0pzuw+KtxJ5ZU6DvOn+0k/+2Xgd9ZgTSc41A
	 V3BEpSMkuKOfyhFkdUQq8ApIRzr0FNlDOE+3y7DJxx6bkfSf8YP4Nz7ixVdr80vOf47S1rIjY+h8
	 isHhsmGgcu04hsPAQCkoRKl95Bk0NUwbNijyh/krux2rU6nCbJMziYwtwpc6lJzlwtr5ZeNvUP1b
	 lLgWZxHoDZVBUV3AXiTekCnVjgA0q5J6y3N5pJFkzPDEnZkbZUE5X5hGGNpBuC8F3rycqI0hfGh3
	 cbBd1bQxi8ocTuX7p+yKouNIv+tlTeWfI3LMhhOwuWfxkKzVNwr9mtoUUKPruxrgp73j1nBecUmP
	 YRrcopdCp0SM5Sg9QgY191GpxNWFHzGVOfSKh13vKHXNLV5MoTjC12kxQhukur6MKjAzJuxHI3r6
	 MCBsL9rx6GmQpLMGLwZsuZS1PnV7vELTPckeEZyb5dZILdbMflxCF7X01ZTumWioyXX8RrdPIvzo
	 Gs0yX/0ALWRcNRprYf+FjqwI4FivT6xms6AMNPyISYsELzDuVk/yCVpVt6n26LUBp/EuM5fcK+c3
	 pCvGFisMBp1z8o91PzegX/nAMG/qEDdlNgRuWcGQ7b4NdUsoox/wBYP7R3X7eNdCwtZ/e0aF9txI
	 vDxNe3h/hXVYejjXwZft+t7Lz/m9V+UF+9q4zhm399d0tNOJHEDqz8oU157c2fiJMvKFmQdA0fa1
	 4cc9b4dW44Bxs5u6UcLMS+ahrxCo+MTJV+iFYMifkE8uXsG/huqYPHzDi/vSdNl1Bt+9b6s8Cp5f
	 w/n63ZNcMtUQz1WXM8tdmQQBgqS5nRTVU0NvpVC4SIQdYUDSGZijIPRSnKjBEGCM58U4F7rx8pfF
	 eRWFFtsicTrY/D6XrIbqsyOQNKdqS3yE3Ddlf9J71y/HRwv3SmJlNxawfNNVxaW03VDXgIKCtaye
	 D4IeFMA1zAeosvyYmnTzNzTTWm4Z71T837p0PoBbXUJ4XIYzH0woOosryGY3eze37u0ZW+gPEK0B
	 ZJTQxL9Cd0gim00stPhf/VEx6ggM1MI5wdDpJ7
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Dai Wenjie <3596417740@qq.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bo cao <treebacker@foxmail.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Dai Wenjie <3596417740@qq.com>
Subject: [PATCH net v4] ipv6: reject datagrams that leave no room past the fragment header
Date: Mon, 14 Dec 2026 22:00:13 +0800
X-OQ-MSGID: <20261214140013.3403-1-3596417740@qq.com>
X-Mailer: git-send-email 2.43.0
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

__ip6_append_data() does not check that fragmenting can make progress.
When the MTU leaves only 8..15 bytes past fragheaderlen, maxfraglen
collapses to fragheaderlen and the clamp below reduces datalen to zero:

    if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen)
            datalen = maxfraglen - fragheaderlen - rt->dst.trailer_len;

The paged allocation path (MSG_SPLICE_PAGES, MSG_ZEROCOPY) then computes

    pagedlen = datalen - transhdrlen - fraggap     (underflows)
    copy     = datalen - transhdrlen - fraggap - pagedlen

where the two underflows cancel and copy evaluates to zero, while
skb_put(skb, fraglen - pagedlen) wraps back to a valid size.  length -=
copy + transhdrlen consumes nothing, so the loop re-enters alloc_new_skb
and allocates one skb per iteration until the socket wmem budget
(2 * sk_sndbuf) runs out and the send fails with -ENOBUFS.

The same state is reachable without the paged path: rawv6_sendmsg()
passes transhdrlen == 0, so copy is zero rather than negative and the
existing copy < 0 check does not fire.  It is also reachable through
xfrm, because ip6_append_data_mtu() subtracts rt->dst.header_len from
mtu for the first fragment and can lower maxfraglen after the entry
checks have passed.

A 64-byte UDPv6 datagram with IPV6_MTU=1280 and a 1232-byte routing
header (fragheaderlen 1272) reproduces this on 6.12.96: with SO_SNDBUF
set to 128M, splice() burns hundreds of milliseconds of CPU and
allocates about 514 MB of transient kernel memory before ENOBUFS.

Two tests are needed.  The clamp condition itself cannot be trusted when
maxfraglen < fragheaderlen: if cork->length > mtu the ternary selects
maxfraglen, the threshold wraps to 0xfffffff8 and the clamp is skipped,
so a test placed inside it would never run.  That gate uses the same
cork->length comparison the clamp does, so datagrams that fit in mtu are
unaffected and are still sent as a single packet.

Inside the clamp the test follows what the loop does next.  Once the
clamp has applied, the trailer add-back restores datalen to room, so the
allocation puts fragheaderlen + transhdrlen + fraggap + trailer_len
bytes.

On the paged path the payload is spliced by the append branch, which is
only entered while skb->len < maxfraglen; the allocation branch resets
copy to 0 for MSG_SPLICE_PAGES, so the arithmetic copy value does not
drive progress.  The allocation therefore has to fit in maxfraglen and
room must be at least need + trailer_len.  Equality recovers after one
extra allocation round with transhdrlen reset to 0.

On the non-paged path copy is room - need and the existing copy < 0
check covers the rest, so only a room smaller than need can loop:

    need_min = need ? need : 1;
    limit    = paged ? trailer_len + need_min : need_min;
    if (maxfraglen < fragheaderlen || room < limit)
            reject;

The one in need_min keeps an empty datagram with room == 0 out of the
loop on the non-paged path.

The paged flag is also set by MSG_ZEROCOPY and by UDP_SEGMENT.  Both
zerocopy paths require csummode == CHECKSUM_PARTIAL, which in turn
requires headersize == sizeof(struct ipv6hdr); fragheaderlen is then 40
and room stays far above trailer_len + need, so the test passes for
them.  With xfrm the first-fragment mtu is lowered after those entry
checks, so such datagrams can still be clamped, and the test then
simply passes.  UDP_SEGMENT sets paged regardless of checksum mode but
builds with mtu == IP6_MAX_MTU, where room is likewise huge.

A zero-payload datagram of exactly mtu bytes is never clamped and still
works.

Tested on 6.12.96.  With IPV6_MTU 1288 and fragheaderlen 1272 the first
fragment has room == need == 8, and a 200-byte splice() completes, which
exercises the extra allocation round above.  With a transport-mode ESP
SA (cbc(aes) + hmac(sha256)-128, ::1) so that trailer_len is 33,
and IPV6_MTU 1320 (first-fragment mtu 1296, room 16, need 8), the paged
path returns -EMSGSIZE instead of looping while the non-paged path
sends the same datagram; the SA packet counters were checked to confirm
the datagrams were actually transformed.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

Found by manual inspection of __ip6_append_data() that started from
CVE-2026-53362 (736b380e), with LLM assistance for the initial code
reading; the analysis and the reproducer were derived and verified by
hand.

Signed-off-by: Dai Wenjie <3596417740@qq.com>
---
Changes since v3:
 - make the in-clamp test branch aware: the paged path requires
   room >= trailer + need, the non-paged path only rejects a room
   smaller than need.  This answers the two medium findings of the
   v2 review: datagrams that fit in mtu are no longer rejected, and
   the trailer is no longer subtracted from the bound for non-paged
   sends.
 - the window test stays outside the clamp because the clamp
   condition itself wraps when maxfraglen < fragheaderlen; datagrams
   whose fragment headers exceed mtu are covered by the entry check
 - tested the equality case and both paths with a transport-mode ESP SA

bo cao's v4 addresses the same guard at function entry.  This series
checks after ip6_append_data_mtu() has lowered mtu and includes
dst.trailer_len, which is what closes the paged + ESP case: with a
transport-mode ESP SA, a first-fragment room below trailer_len + need
(8, 16, 24, 32 or 40 on the 8-byte grid) still loops under the entry
check.  If both land, the in-loop test is what covers xfrm.
The bound follows need rather than a fixed amount of room: with a
16-byte fragmentable destination option, room 16 and need 24 is
rejected here, while an entry check requiring room >= 8 admits it.

Changes in v3:
 - gate the window test on cork->length > mtu, so datagrams that fit in
   mtu are not rejected
 - keep a window test inside the clamp as well, since room has wrapped
 - move this changelog below ---

Link: https://lore.kernel.org/netdev/tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com/
---
 net/ipv6/ip6_output.c | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 50b41be5d..2549abdf4 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1610,8 +1610,41 @@ static int __ip6_append_data(struct sock *sk,
 			 */
 			datalen = length + fraggap;
 
-			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen)
-				datalen = maxfraglen - fragheaderlen - rt->dst.trailer_len;
+			/* When the datagram has to be fragmented the clamp test below
+			 * wraps if maxfraglen < fragheaderlen, and is skipped.
+			 */
+			if (cork->length > mtu && maxfraglen < fragheaderlen) {
+				err = -EMSGSIZE;
+				goto error;
+			}
+
+			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen) {
+				unsigned int need = (unsigned int)transhdrlen + fraggap;
+				unsigned int room = maxfraglen - fragheaderlen;
+				unsigned int trailer = (unsigned int)rt->dst.trailer_len;
+
+				/* With the clamp applied, the trailer add-back below
+				 * restores datalen to room, so skb_put() asks for
+				 * fragheaderlen + need + trailer bytes.  On the paged
+				 * path the payload is spliced by the append branch,
+				 * which is only entered while skb->len < maxfraglen,
+				 * so the allocation has to fit in maxfraglen.  On the
+				 * non-paged path
+				 * copy is room - need and the existing copy < 0 check
+				 * covers the rest, so only a room too small for need
+				 * can loop.  maxfraglen < fragheaderlen leaves room
+				 * wrapped; test it before room is used.
+				 */
+				unsigned int need_min = need ? need : 1;
+				unsigned int limit = paged ? trailer + need_min
+							   : need_min;
+
+				if (maxfraglen < fragheaderlen || room < limit) {
+					err = -EMSGSIZE;
+					goto error;
+				}
+				datalen = room - trailer;
+			}
 			fraglen = datalen + fragheaderlen;
 			pagedlen = 0;
 
-- 
2.43.0


