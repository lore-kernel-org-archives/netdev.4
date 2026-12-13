Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165947;
	b=FI+rmcoIJ3Sh1je3HHmvS/s+cG4IhkDvJBH4NJujZAbuD2HPhCCB2bFWNs9EjsafSOUo
	 PEetGVIjSaujZD3HO06deoS9xGapvnAd/b6/CwB6uutJK/OMU4Kv7NGDz5Byz+F8lB1SK
	 7TqUc1ot3aZRPf1+3Dw0wD6SHnSVrgwVt+9LotOuqyOIRkyuvArmVxoCRQs3vQKMEFjmB
	 xfYIhMB1PIhn8gEHqGqiYuFtrvqTFEpgOnpMXbqonC+GZPvbF8gOW16I75Kv6vJoGEdlP
	 SUkyxLxRR2H7I67F/AQ3sCom4cHl3K+gMjHnt82hfFZMKrV2OKFASHs1SouP2AshWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165947;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kwhWdgl2qiuKaMIpDNUhtJ7JzTSFWNP6/QUxQfa3rDc=;
	b=zlb315eBiwwRBFrmDKU283S95yhUWmn9sUc6QAbJ3KXLWq8Fky7IleVFLduum7W0JVES
	 QDcTZTd1YM16evsKRRBjfQJ9hMQ+CiHubCcADsX1RjGzURfqRbrwOF9nPMsJ8NR9++2Dl
	 zbJqt4Lp1eCO2uc23LYP4y28sKXtuO90KCAvclBmLBCt6HcPZ/9PRF/pJ2gFXtyfMt92Z
	 JIAbiSB5omKLWfna5A0L+j0uVyq45HWG+meyc20/enVR7EWBcqJEa92SNCA3OtmSoCHuo
	 WorNGBX9OYta4zMt+Gar8R7emKxSdD3apwJ7pvk6rKOW3fWWIWJgyvxSCTJ+ZFDJmJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XQBjB2Xq;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C63606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XQBjB2Xq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797165936; bh=kwhWdgl2qiuKaMIpDNUhtJ7JzTSFWNP6/QUxQfa3rDc=;
	h=From:To:Cc:Subject:Date;
	b=XQBjB2XqvnQ7fC6cigi/QNzHK3r/zD+484y12lQdcXVIR8CVhhSgLfZSqrYFyCCQ0
	 2E//oGP1k/hNYb636SqO+/fauBsTH4+9G1pibiIBaxcnmIySFhNOL5Ykfx0p7BFJ2F
	 bwtecdovllctVRD5GH7p8EVVF/HYs5MW9dCru4nM=
Received: from time-VMware-Virtual-Platform.localdomain ([121.231.158.254])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id B620904E; Sun, 13 Dec 2026 20:45:34 +0800
X-QQ-mid: xmsmtpt1797165934twld7odik
Message-ID: <tencent_2CF86E4D8D91845BFEA535F92F06DF856A09@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoefKyP3xzI9LvTuU/V2gIj0fyqFkYZqOUMFnGEnyWXw50JbBixXy
	 Hs/3x2mTb/Vo67ZzZVhTiSJee+HqCkutVIERBaYnKmcnYZHuD5cOoPwG7Nsh+2sYPIo1VPN0/Gzr
	 bSwZ5kq6qNVEorLq7vKN1Ft9Pj75oAYH2M8JaH9fh0aoTFKN0p2IExtPBCgQdYV3oBgJShjKNZ4e
	 y82TIgsIP4rDt5PTPyQAbhWtTMnpGu0cRg46GgMz6VU+EM3CJyJDFg+G5r8lhivl57tlP1SPlF2t
	 ZQHczMxCo17NfrA6zKBekmDPYP0W101raKdMTwEJNM9oAfWKYpW8+sOZkkh4eQ2IrK7981aMAX/j
	 l3tqnDiZi3sI7hMMpvTfW2qjtc2zQ8gzfMMuVbRG0888xqKoZXU8dcsxsAKJeLdJcVUYC6qrKwNN
	 Jr67qhRHUZC57uapecYLbhjCbTTHcYIHI5MQzKGuv2HI6QNjyGE5Wmw/s7FXCVCmA/eDWoK3PU0o
	 z+NwT+/XyqaN7t6O/cir4JDIkANIAxE2xoCbifJjzdqdMl6CL+pwqfuVadGXHzOY956VSCeXL13o
	 fX7cc7v7IcU+55TGhOFjMVKJrg1jily2DDL0EWyTWB6wgmygJg90Erdp9kifD5gefQd6ZQbMI8/F
	 RCvCfk1Rbua09ESax7MjtP4jd9Ax945XYN4c03hGKIv5teqoUjZS2qXXDiGJ9OP0yfZGIxlmE5G4
	 Yc0v4fDrclYU3xnr7jjgF0eNtU44iB/1rE2B7ZJL4nc5Md6OUOcwzS9uI/8hAQkQmrEHKiU6YQZL
	 SsFwbA+lT9UAWXdc25vJL0DvAEK/YTyiDtXnjRNTMYbvQdpe2fMXIG5BoayP9PVMFuyM1EypOglZ
	 zusLxXW44XFoWNeLRzRhRNgGX+13xTM1/CO4RjaB/d4qV9iG3/DuXiDdRSPPYqqYW6iZGAP2Ifni
	 ye0XPfsh67QZgXW/my44bos85gXzUn7A1mpuIMmroMGrNr7p1eMGLD1AldolTAKKB3rA0bbNuoyc
	 X5+JQCxDKZyY+GUkP2xjJoBBdXZ9iUhLxdKzKLhdqmmoIb9yp56U9AZ8t5WYsrVIU9AnipBc6X68
	 iP+7p4
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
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
Subject: [PATCH net v3] ipv6: reject datagrams that leave no room past the fragment header
Date: Sun, 13 Dec 2026 20:45:30 +0800
X-OQ-MSGID: <20261213124530.3536-1-3596417740@qq.com>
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
mtu for the first fragment and can lower maxfraglen below fragheaderlen
after the entry checks have passed.

A 64-byte UDPv6 datagram with IPV6_MTU=1280 and a 1232-byte routing
header (fragheaderlen 1272) reproduces this on 6.12.96: with SO_SNDBUF
set to 128M, splice() burns hundreds of milliseconds of CPU and
allocates about 514 MB of transient kernel memory before ENOBUFS.

Reject with -EMSGSIZE when the room left after the fragment headers
cannot hold rt->dst.trailer_len followed by transhdrlen and fraggap.
The arithmetic stays unsigned, and neither maxfraglen - fragheaderlen
nor room - trailer can wrap.

Two tests are needed.  The clamp condition itself cannot be trusted when
maxfraglen < fragheaderlen: if cork->length > mtu the ternary selects
maxfraglen, the threshold wraps to 0xfffffff8 and the clamp is skipped,
so a test placed inside it would never run.  The gate uses the same
cork->length comparison the clamp does, so datagrams that fit in mtu are
not affected: they never clamp, and with mtu - fragheaderlen in [1,7]
they are still sent as a single packet.  When the clamp does fire with
maxfraglen < fragheaderlen the datagram does not fit and cannot be
fragmented, and the check inside the clamp rejects it before room is
used - room has wrapped by then as well.

Datagrams whose fragment headers alone exceed mtu are already rejected
by the existing entry check, and a zero-payload datagram of exactly mtu
bytes is never clamped and still works.

Signed-off-by: Dai Wenjie <3596417740@qq.com>
---
Changes since v2:
 - gate the window test on cork->length > mtu: v2 rejected datagrams
   that fit in mtu (a raw send of 3 bytes with IPV6_MTU=1283 and
   fragheaderlen 1280 returned -EMSGSIZE)
 - keep the window test inside the clamp as well, since room has wrapped
   there and the datagram cannot be fragmented
 - describe the xfrm path, and the entry check that covers datagrams
   whose fragment headers exceed mtu

Changes since v1:
 - move the test out of the clamp, and correct the claim that the
   non-paged path is unaffected
Link: https://lore.kernel.org/netdev/tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com/
---
 net/ipv6/ip6_output.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 50b41be5d..9861482fa 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1610,8 +1610,29 @@ static int __ip6_append_data(struct sock *sk,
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
+				/* maxfraglen < fragheaderlen means room has wrapped;
+				 * test it before room is used below.
+				 */
+				if (maxfraglen < fragheaderlen || room <= trailer ||
+				    room - trailer < need) {
+					err = -EMSGSIZE;
+					goto error;
+				}
+				datalen = room - trailer;
+			}
 			fraglen = datalen + fragheaderlen;
 			pagedlen = 0;
 
-- 
2.43.0

