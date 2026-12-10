Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875629;
	b=3uAWCchmAE6K/GmM6OSuG+yI4CRVrzKDWrtP6HEzJbQ+bBhH6Jo1OESbPDuTdwl9gd0X
	 L3Fyytt1WJrkmclRdc+WZEhjaQqHxGBI01OkIoAHE/Q14kWnNFDBLjdzQ1LdrhArxPY9w
	 +a02JIjHskCTeoNlpvKizoQm29Bpkgb1WJIJy/ERDSjTbSgA4g1/8KL8vfZvY+yPLKKpH
	 1dagQo6qr7d9R6K1XZ7jDaaCyx06wtZC70CWOimZR/i9KZYBpiCqXsgWn8E5RFnWyoOcR
	 kQHhkeGRAl/3jS3NgjW+hq4rS3cfG2eBz1iBHYLEM2QsZWMniac1/kKaE5dzGqxZN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875629;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=V9CwTEFK68EHVDIj/AfG1UocfZlYt8SiccrTH79tIwk=;
	b=qdrk9tRf5rqD/vrQ7nmgoMze549kDK+/46XgMrrkhLDjDsAYELtQzeZTKzxkDvR0HLsa
	 YagYDzzduInlsPF5C+tLhssHB7tjEmui/S7KDM8yK74R6gjHoQ+PdTBXwKFSZ+NLELvXO
	 Sazd4hZ8Z+c2fOSBHI2VpxOSTT84Z2XJgowOvq1PIG1llUY4gUIdC8+mPC+gzhgWU2lTF
	 kiMAZXya9s3Zbfav7jH+gEx7zwimqZf28JWxZWuktHFGpLlnXA1G21C+3zno7rqEUOtDT
	 OJcrQiIeXJH2/JDjLSJkZWu6pNNC1GGG1/aI8Tcy8LPB6PWY5owFJI5xy1ER20XfqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Gf9adUrV;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64943606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64943606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Gf9adUrV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796875617; bh=V9CwTEFK68EHVDIj/AfG1UocfZlYt8SiccrTH79tIwk=;
	h=From:To:Cc:Subject:Date;
	b=Gf9adUrVSh2+l/y7IQzOgVv1S0A/niMYtjPgHbeI8Hl8Ead+ptZ9DDZfJDc+/amyW
	 CtClmxJ32HDB6hqtd+M+sU71Vq2LbDpJi4AQlwMVbmDwUi7LUcoJxfwh6BYC5NEvyy
	 jWtq4/s0Dd86J45RkqVMQUBcNjCgyatnqU6uKSbw=
Received: from time-VMware-Virtual-Platform.localdomain ([121.231.158.69])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 1B6800E6; Thu, 10 Dec 2026 12:06:54 +0800
X-QQ-mid: xmsmtpt1796875614t62uc68iz
Message-ID: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
X-QQ-XMAILINFO: NcJw5CIirWgGD3zNbz2BoluzmjmKjK4gOPF7E2STt7WP1sJO+EiUxRnZ5U5Mau
	 5iAKt+qO+cHOpyRF3gQehUI8BcplbNlxEe0LTanO0T9UMOwPpcikoBy6ZtPIgru82girUGIRE8DP
	 0+FnpUus6jNNuuDvt3ONnQH17luZCCIRUWfrjc3QXNGeQ8gXmYcxkeLRzhS8X7qTr1lIT3UBLQC5
	 ESZNHiD83ZbifTpsN5EzAypua20na1uC/+1CMUiqnBhTJBsQ68xOIgXBvwDvdadTC8wZ2MPbmNEq
	 VLw6had0DsI8S/doATvLKQWWAgaL5281KGEnCZ8hzsZmru0awPUpSvXxmlWo+Qt6fGS99HVZPA5G
	 vQEnpz3ytFDkroxZwMQ9APSjrrZc/VQ2l5lnWOmL/4kKZ+kDs9bIjADMfh3MFUBDGTLxVQKLfmVN
	 yXvs/QetQ9JNm/fiQbMBhD90NRMA7wmXgLhK2DrN4b+nqltviEfFq+Rd5WlvwZrRCsak70qtLi1n
	 YUJJnjIDSD42S8SZeEgoGRZHVEse+VZa2Cw+/TC8fFfhpKPE2tPuNReVrXIbz4spKJsP293jefCj
	 eODElLIKYsRlBwdUkYkjp/2OYsU6Tw2cMWvFh26GW8fOoI4r0mYaHiBrgLITK5eFhaJMbCUuBtTb
	 Vl9cG5WACsIjp09p0puZ8Qdj9Gx7hriGt5SHFYbqNsSkUFT5y5m90y3CGNS9htf6GLo2J0SDcSQs
	 MG4w5CjM2ZMMzkW6CfmI5lw4d4ESafsbczzyTVvOfmyX+1vqaaPcbihsoJtbeQgDwJoJ/OfXQb62
	 WyCphMWEmbfuALQ1T/+rsIy9Sz3kWtxX9iXUlUqoKpEsYUU+Ju07adi9X5wGHYnDeN3S0Gs3tgUT
	 vKcy6vbcpVYiNoHNQr44I6qP3v5uFzit7ujktHpGYl29nhiaueaxNQZIcGHcolHQUYjValYzH8bD
	 Eay9qRq3rYkvB9CoNmIEIHqQoOMGPWyDEZd3yV6QHbZV8zw5BVaSZF8QXo0LLli2WUN5WnU8XJEc
	 E9KdN3DbFSwwqWHUEL
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Dai Wenjie <3596417740@qq.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Dai Wenjie <3596417740@qq.com>
Subject: [PATCH net v2] ipv6: reject datagrams that leave no room past the fragment header
Date: Thu, 10 Dec 2026 12:06:50 +0800
X-OQ-MSGID: <20261210040650.3401-1-3596417740@qq.com>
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
copy + transhdrlen therefore consumes nothing, and the loop re-enters
alloc_new_skb, allocating one skb per iteration until the socket wmem
budget (2 * sk_sndbuf) is exhausted; it then fails with -ENOBUFS.

The same zero-progress state is reachable without the paged path:
rawv6_sendmsg() passes transhdrlen == 0, so datalen is zero, copy is
zero rather than negative, and the existing copy < 0 check does not
fire.

A 64-byte UDPv6 datagram with IPV6_MTU=1280 and a 1232-byte routing
header (fragheaderlen 1272) reproduces this on 6.12.96: with SO_SNDBUF
set to 128M, splice() burns between 152 ms and 1.7 s of CPU depending on
the run and allocates about 514 MB of transient kernel memory before
returning ENOBUFS.

Reject the datagram with -EMSGSIZE when the room left after the
fragment headers cannot hold rt->dst.trailer_len followed by
transhdrlen and fraggap.  The arithmetic stays unsigned throughout:
maxfraglen, fragheaderlen and fraggap are unsigned, and the subtractions
are guarded so that neither maxfraglen - fragheaderlen nor
room - trailer can wrap.

The window test sits outside the clamp.  When mtu - fragheaderlen is in
[1,7], ((mtu - fragheaderlen) & ~7) is zero, so maxfraglen becomes
fragheaderlen - 8 and the clamp condition evaluates
"datalen > 0xfffffff8", which is never true: the clamp, and any check
inside it, is skipped for those callers.

Because the new rejection happens earlier than the arithmetic it
replaces, sends that previously fell through to the non-paged path and
failed with -EINVAL there now return -EMSGSIZE.

A zero-payload datagram of exactly mtu bytes still works: it is never
clamped.

Changes since v1:
 - move the maxfraglen < fragheaderlen test out of the clamp, so it also
   covers callers whose clamp condition wraps and is skipped
 - correct the claim that the non-paged path is unaffected; with
   transhdrlen == 0 copy evaluates to zero and the loop is reachable
   there as well
 - document that such sends now fail with -EMSGSIZE instead of -EINVAL

Signed-off-by: Dai Wenjie <3596417740@qq.com>
---
 net/ipv6/ip6_output.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 50b41be5d..b4e25edf1 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1610,8 +1610,26 @@ static int __ip6_append_data(struct sock *sk,
 			 */
 			datalen = length + fraggap;
 
-			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen)
-				datalen = maxfraglen - fragheaderlen - rt->dst.trailer_len;
+			/* mtu - fragheaderlen in [1,7]: maxfraglen ends up smaller
+			 * than fragheaderlen, so the clamp condition below wraps and
+			 * is skipped entirely.  Nothing can be sent in that case.
+			 */
+			if (maxfraglen < fragheaderlen) {
+				err = -EMSGSIZE;
+				goto error;
+			}
+
+			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen) {
+				unsigned int need = (unsigned int)transhdrlen + fraggap;
+				unsigned int room = maxfraglen - fragheaderlen;
+				unsigned int trailer = (unsigned int)rt->dst.trailer_len;
+
+				if (room <= trailer || room - trailer < need) {
+					err = -EMSGSIZE;
+					goto error;
+				}
+				datalen = room - trailer;
+			}
 			fraglen = datalen + fragheaderlen;
 			pagedlen = 0;
 
-- 
2.43.0

