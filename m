Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667293;
	b=0FG4XqzJQIFbQ2n4XzWawUYLNfrqVuATCpUDL0dx2Sjpt2vWBFz4o3vQeZrux0r4woSu
	 dn7NVFwe1j1cHLinnhEP7uimw3OQFNg8VGJBf3GTXIABiX+4Pjk1YZUBnaXBZfK2zIKbk
	 qxWN50prCbNbMdDrlkIs6nthD9eLkoZXo5QhsZRbCmzMaSwx9GpjxIvQRe7W2FOKKE94n
	 yowSylUin8MKS42K+/r/l/7fL6//5gshqAkne3NnwrWEj+R35CNsv7Ivk64+pfz9+mow5
	 5UQIsqe5evos6f77Ku9Vi2U7xpVdlqjqTr5sYRYOEJc7mbxro4bjq9gxqilQlHz+Uug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667293;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qGJUEtOE/yyLrq8Um5vjTlnW+eCwXytLZOvnjCe2UhA=;
	b=pDuKrgpKRV/RCtl2Bpl4JgLd0r7LPgS18ppHlaE68dpzzZw6WB14m83ZQAf6If3scYi+
	 iyUnsofpQbs6QpPU0+wJwfP6LtFsn48OMzeQRI6AlrEs5k3fGfyYE4GlfxzBEEakZxp2k
	 3KrUw5idEcSvqJ/YjJwPTmdyiy+QQcETFC7bnXwO4zB3jWfWmYoFxSOSto7Y/r8gD07Cq
	 F1WLyXCnASxOuCJobk0ZFsoDk6hkx+54UpPYen/yXevUV28kWf+4q6W9v+Y/zAauxpJQi
	 baBbWLeuNDs34CwMXDuwaKzx9LidtumpKKZO5cwZQ0y8F4Gu944hAst/ism+J73Gjsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqgZ27m6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3455F606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqgZ27m6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521811F000DA;
	Wed, 30 Dec 2026 21:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798667293;
	bh=qGJUEtOE/yyLrq8Um5vjTlnW+eCwXytLZOvnjCe2UhA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mqgZ27m6MMlulNdxNNuFOxTabaLVR0ohu7JW0wpjMrc/YN1IRqxGqvwUhsYVrhwWP
	 mQGgW/9DjXTzH1AUxyNh3iZrQKJwcnoiDRUi/lB3taM+k7OClnKBCJeuWpVW/ADBp4
	 tAAs6XGVhqg4a+R07aGd5ndAf9MkZuotW3BLRYrOAHLBvN4lyyw5HVP4Kq1P/xdMJJ
	 YooPPzaE3GPHi63wq0nJAXLy3CvETbtX+fCUNKVBAnV9a0+cd2/K4J6sbDuwNHuU7U
	 YtIW3vCWyhmd2HiV+hwSIwxqyTp3UX+yST4hgDt6Fn+l8G8ndbp9i10jbUN5OHLXFW
	 eg618Ij+weTmA==
Subject:
 Re: [PATCH] tipc: fix uninit-value read of destnode in tipc_skb_dump()
From: netdev-bot+sashiko@kernel.org
To: wangxiaolei01@kaihong.com
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, tuong.t.lien@dektech.com.au, ying.xue@windriver.com,
 netdev@vger.kernel.org, syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com
Date: Wed, 30 Dec 2026 21:48:11 +0000
Message-ID: <179866729185.2435140.7137074100643421058@kernel.org>
In-Reply-To: <20261229034747.1730864-1-wangxiaolei01@kaihong.com>
References: <20261229034747.1730864-1-wangxiaolei01@kaihong.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix for uninitialised header reads in tipc_skb_dump() is
  incomplete: a CONN_MANAGER / CONN_PROBE_REPLY message still makes it…
- [High] The new check in tipc_skb_dump() (net/tipc/trace.c:74) treats
  only a header of exactly SHORT_H_SIZE (24 bytes) as lacking word 7, so…
- [Low] The patch changes the positional layout of the tipc_skb_dump()
  trace output for short-header messages.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  link_retransmit_failure() (net/tipc/link.c:1219-1220) has the same…

--

tipc: fix uninit-value read of destnode in tipc_skb_dump()

This commit makes tipc_skb_dump() print the destnode field only when the
message does not have a short header. Short headers do not contain word 7, so
the previous unconditional msg_destnode() read uninitialised skb tailroom and
triggered a KMSAN report from the tipc_sk_filter_rcv tracepoint.

Closes: https://syzkaller.appspot.com/bug?extid=d00b329f053c4ed77a7a

> diff --git a/net/tipc/trace.c b/net/tipc/trace.c
> index 7d2931521e0eb..d863094ca0380 100644
> --- a/net/tipc/trace.c
> +++ b/net/tipc/trace.c
> @@ -71,7 +71,8 @@ int tipc_skb_dump(struct sk_buff *skb, bool more, char *buf)
>  	i += scnprintf(buf + i, sz - i, " %u", msg_hdr_sz(hdr));
>  	i += scnprintf(buf + i, sz - i, " %u", msg_data_sz(hdr));
>  	i += scnprintf(buf + i, sz - i, " %x", msg_orignode(hdr));
> -	i += scnprintf(buf + i, sz - i, " %x", msg_destnode(hdr));
> +	if (!msg_short(hdr))
> +		i += scnprintf(buf + i, sz - i, " %x", msg_destnode(hdr));

[Severity: High]
Is msg_short() a strong enough check in tipc_skb_dump() for headers supplied
by a peer? It only matches a header of exactly 24 bytes:

net/tipc/msg.h:msg_short() {
	return msg_hdr_sz(m) == SHORT_H_SIZE;
}

while tipc_msg_validate() in net/tipc/msg.c accepts any header size from 24
to 60 bytes, for any message user or type:

	if (unlikely(hsz < MIN_H_SIZE) || (hsz > MAX_H_SIZE))

With a 28-byte header, msg_short() is false and msg_destnode() reads bytes
28-31, which are beyond the header.

tipc_rcv() filters most direct unicast packets like this by comparing word 7
with the local address, but an inner message in a MSG_BUNDLER packet skips
that check:

tipc_link_input()
  tipc_msg_extract()
    tipc_buf_acquire(28), only 28 bytes copied
  tipc_data_input()

tipc_sk_rcv()
  tipc_sk_enqueue()
    tipc_sk_filter_rcv()
      trace_tipc_sk_filter_rcv()
        tipc_skb_dump()
          msg_destnode() reads unwritten tailroom

The other optional fields in tipc_skb_dump() have no header size check at
all:

  msg_nametype()                     word 8
  msg_nameinst(), msg_namelower()    word 9
  msg_nameupper()                    word 10
  msg_bc_gap() for LINK_PROTOCOL     word 8

Can a 24-byte data message of type TIPC_NAMED_MSG or TIPC_MCAST_MSG make the
dump read those words past the end of the header?

The same question applies to a 24-byte LINK_PROTOCOL message, which
tipc_link_proto_rcv() dumps through trace_tipc_proto_rcv() before
tipc_link_validate_msg() has run.

Would it be better to gate each optional field on msg_hdr_sz()? For example:

  destnode              >= BASIC_H_SIZE
  nametype, nameinst    >= NAMED_H_SIZE
  nameupper             >= MCAST_H_SIZE
  bc_gap                >= INT_H_SIZE

[Severity: Low]
Does this shift the remaining columns of the trace output for short headers?

tipc_skb_dump() prints an unlabelled, space-separated list. When msg_short()
is true, the destnode column is now dropped without a placeholder, so seqno,
ack, bcast_ack and every later field on the msg line move one position left.

The commit message describes only the FIN sent in TIPC_CONNECTING, but
tipc_sk_finish_conn() in net/tipc/socket.c selects short headers for data on
established connections as well:

	msg_set_hdr_sz(msg, SHORT_H_SIZE);

so ordinary connection traffic also gets the new layout.

The commit in the Fixes: tag says the raw dump data "can require a tool or
script to parse". Could a fixed placeholder such as 0 be printed for short
messages to keep the layout stable? Otherwise, could the format change be
mentioned in the changelog?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
link_retransmit_failure() in net/tipc/link.c need the same check? It prints
msg_destnode() for the skb at the head of l->transmq without testing
msg_short():

net/tipc/link.c:link_retransmit_failure() {
	...
	pr_info("sqno %u, prev: %x, dest: %x\n",
		msg_seqno(hdr), msg_prevnode(hdr), msg_destnode(hdr));
	...
}

tipc_link_xmit() queues short-header messages on l->transmq unchanged. If one
of them is at the head when the retransmission failure is declared, word 7 is
not a header field.

The dest: value in the kernel log would then be user payload or, for an empty
message such as the FIN from __tipc_shutdown(), uninitialised tailroom. This
path does not need tracing to be enabled.

>  	i += scnprintf(buf + i, sz - i, " %u", msg_seqno(hdr));
>  	i += scnprintf(buf + i, sz - i, " %u", msg_ack(hdr));
>  	i += scnprintf(buf + i, sz - i, " %u", msg_bcast_ack(hdr));

[Severity: High]
Can the switch that follows this hunk in tipc_skb_dump() still trigger a
KMSAN report from the same tracepoint, using only kernel-generated traffic?

CONN_MANAGER shares the inner switch on msg_type() with the payload messages,
and CONN_PROBE_REPLY has the same value as TIPC_MCAST_MSG:

	#define TIPC_MCAST_MSG          1
	#define CONN_PROBE_REPLY  1

A probe reply therefore takes the multicast branch:

net/tipc/trace.c:tipc_skb_dump() {
	...
		case TIPC_MCAST_MSG:
			...
			i += scnprintf(buf + i, sz - i, " %u",
				       msg_nameupper(hdr));
	...
}

msg_nameupper() reads word 10, bytes 40-43, but the probe reply has only a
40-byte header and no data:

tipc_sk_check_probing_state()
  tipc_msg_create(CONN_MANAGER, CONN_PROBE, INT_H_SIZE, 0, ...)

tipc_sk_conn_proto_rcv() on the peer socket
  msg_set_type(hdr, CONN_PROBE_REPLY)
  tipc_msg_reverse()
    tipc_buf_acquire(hlen + dlen, GFP_ATOMIC), 40 bytes initialised

For a connection within one node, that same skb reaches
trace_tipc_sk_filter_rcv() on the probing socket. The new msg_short() check
is false for this message and guards only word 7, so word 10 is still read
from uninitialised tailroom and copied into the trace buffer.

This needs the tracepoint to be enabled and the probe timer of an established
connection to fire.

Should the name fields be printed only when msg_isdata() is true and the
header is long enough to hold them?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229034747.1730864-1-wangxiaolei01%40kaihong.com
