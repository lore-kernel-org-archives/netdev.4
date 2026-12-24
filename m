Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077674;
	b=IoZ6KtLLH2DGZ7sGRhxMmSTNne5nFBitOw2jqWCSeGK25m0cO/sv9dPj+/vQpy/wQBq5
	 3C22un0kHe+FHGytP4znX42MDXfmVZZ8FbTtHCb/27iDrJrdOd4/YYfHOSovyYpwcYMgJ
	 zoZQw0M/psD7tSupqfWDfGxj8vdndB9BCLBXmmuAdj/v6y8+r7iyv0p7d/H1ETl5KSQwy
	 rrNltdgYUz7dIMXlfFbWC61K+gX2nc8IDEe8zV7uvAYLYi76g/IoYT/6zkcdmsb9xvCnR
	 I6n3Ivy3Eu0EX6cZ5zFLzCXoGKPwj5nXSes13c0bn1qMI23R8rUAYcxC0/U3rz551bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077674;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=l5ppvKh5XAvlGSwmHOZB0XnC7OrsJdQf0R5b98JlV+A=;
	b=faOGi60cTOmE29QejgttYolkxshPK/2tihiDcnLR9g/YehqNlDHzRRy+RW6V5RJ9F7Vi
	 8Kz47aZobjIxZiS88HQugrPuThABSAIJPrvih7dVRF/zZduyiUVrltAgR3xl5CrJQBHJG
	 jzxQxmtbPMogv3CM22yisA6Y/+QYoGtNQkTniIp6Sda7uSHQ+fq+KbOOL5uOV1AUjWWhA
	 RiPfptGJuqoS3PF6YDwOHbrlw2+t1e7Y7eDafmCPXkr7LKXZyrA+sg+6cP/2QxLEsxtUi
	 kZR5FfnMI71v1zx06UjnTcvs6Djirlyh/ois5TZZvfjjQ+dEUak6XjcbyrIbTNAiqgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b="y/FPUbCS";
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=I62mJnw8;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54CAB606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=y/FPUbCS;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=I62mJnw8
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BO20iWp013590;
	Thu, 24 Dec 2026 03:00:49 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 8671312292E;
	Thu, 24 Dec 2026 03:00:39 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1798077639; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l5ppvKh5XAvlGSwmHOZB0XnC7OrsJdQf0R5b98JlV+A=;
	b=y/FPUbCS+egSxvRG87Qlgf7KSRmgSdSvTOvpckEFCyqvysXxn4dJCB+3MM8TzjIhaPe+UT
	LWeJnprdhfc0AfAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1798077639; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l5ppvKh5XAvlGSwmHOZB0XnC7OrsJdQf0R5b98JlV+A=;
	b=I62mJnw8WmyoxLWw4K9UbIBTm6f2yrv9AsCuSSC4DrroWJlB5vgwfNXupmwQ6zGVY3Z8nB
	SP3OLnZ17Xbl2CIyARDv1TgFa5mY9m/D+4KM14xJt2Q0hs/w8+8FtCrlSIBl1rKeK2zx62
	5KKLezo8m3SKkSEhAihrVbycr+vcZ4G0yRDZZN4mkVkqLeKEjaRnfQV7Qrd0clnahcQVY9
	39DvyCQfQrm3rLXY0j7Qmy4xgriHLw0Z4zW9bwl6HjLqJBD9RkcubclOBG3u1npd2b9pTH
	xjw2NWzIjnGp+msbw5miTDTBlqQl5L6dFNkUtq3RFzXC0PxWBkX+H6NVkPapFg==
Date: Thu, 24 Dec 2026 03:00:39 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org,
        david.lebrun@uclouvain.be,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH iproute2] ip: lwtunnel: check for the seg6 HMAC TLV
 before reading it
Message-Id: <20261224030039.e8c36a1e5cf18684987ee874@uniroma2.it>
In-Reply-To: <540f36b8-d691-4231-bc0c-6b33de9bb9db@kernel.org>
References: <20261217174111.160273-1-stephen@networkplumber.org>
 <540f36b8-d691-4231-bc0c-6b33de9bb9db@kernel.org>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Mon, 21 Dec 2026 18:22:52 -0700
David Ahern <dsahern@kernel.org> wrote:

> On 12/17/26 11:41 AM, Stephen Hemminger wrote:
> [snip]
> > -	if (sr_has_hmac(srh)) {
> > +	if (sr_has_hmac(srh) &&
> > +	    srh->hdrlen >= (srh->first_segment + 1) * 2 + 5) {
> >  		unsigned int offset = ((srh->hdrlen + 1) << 3) - 40;
> [snip]
> > +		if (tlv->tlvhdr.type == SR6_TLV_HMAC && tlv->tlvhdr.len == 38)
>
> a lot of magic numbers here. Are there reasonable names or sizeof
> structs for each -- 38, `*2+5` above, and even the offset of 40?

Hi David, Stephen,

FWIW, seg6_get_tlv_hmac() in the kernel (net/ipv6/seg6_hmac.c) has used
the same values to find the HMAC TLV since bf355b8d2c30 ("ipv6: sr: add
core files for SR HMAC support"). The rewrite below could be done in the
kernel as well. parse_srh() in ip/iproute_lwtunnel.c also uses 40 and
38, both first introduced in e8493916a8ed ("iproute: add support for
SR-IPv6 lwtunnel encapsulation").

As far as I can see, there is no #define for these values in the uapi
headers (seg6.h and seg6_hmac.h), but each one can be replaced with
sizeof. In the code below:
 *) 40 becomes sizeof(*tlv), that is sizeof(struct sr6_tlv_hmac)
 *) 38 becomes sizeof(*tlv) - sizeof(tlv->tlvhdr)
 *) (first_segment + 1) * 2 + 5 is replaced by a check in bytes:
    if (srh_len < sizeof(*srh) + sidlist_len + sizeof(*tlv)) return;

For print_srh(), it could look like this:

--- a/ip/iproute_lwtunnel.c
+++ b/ip/iproute_lwtunnel.c
@@ -101,6 +101,35 @@ static uint16_t read_encap_type(const ch
 	return LWTUNNEL_ENCAP_NONE;
 }
 
+static void print_srh_hmac(struct ipv6_sr_hdr *srh)
+{
+	const struct sr6_tlv_hmac *tlv;
+	unsigned int sidlist_len;
+	unsigned int srh_len;
+
+	/* The HMAC TLV is read from the last 40 bytes of the SRH. The SRH
+	 * must be long enough to hold it after the Segment List:
+	 *
+	 * +--------------+---------------------+------------+----------+
+	 * | fixed header | Segment List[0..LE] | other TLVs | HMAC TLV |
+	 * +--------------+---------------------+------------+----------+
+	 *     8 bytes      (LE + 1) * 16 bytes   0 or more    40 bytes
+	 *
+	 * where LE is the Last Entry (first_segment).
+	 */
+	srh_len = (srh->hdrlen + 1) << 3;
+	sidlist_len = (srh->first_segment + 1) * sizeof(struct in6_addr);
+	if (srh_len < sizeof(*srh) + sidlist_len + sizeof(*tlv))
+		return;
+
+	tlv = (const struct sr6_tlv_hmac *)((char *)srh + srh_len -
+					    sizeof(*tlv));
+	if (tlv->tlvhdr.type == SR6_TLV_HMAC &&
+	    tlv->tlvhdr.len == sizeof(*tlv) - sizeof(tlv->tlvhdr))
+		print_0xhex(PRINT_ANY, "hmac",
+			    "hmac %llX ", ntohl(tlv->hmackeyid));
+}
+
 static void print_srh(FILE *fp, struct ipv6_sr_hdr *srh)
 {
 	int i;
@@ -120,16 +149,8 @@ static void print_srh(FILE *fp, struct i
 	else
 		fprintf(fp, "] ");
 
-	if (sr_has_hmac(srh) &&
-	    srh->hdrlen >= (srh->first_segment + 1) * 2 + 5) {
-		unsigned int offset = ((srh->hdrlen + 1) << 3) - 40;
-		const struct sr6_tlv_hmac *tlv
-			= (struct sr6_tlv_hmac *)((char *)srh + offset);
-
-		if (tlv->tlvhdr.type == SR6_TLV_HMAC && tlv->tlvhdr.len == 38)
-			print_0xhex(PRINT_ANY, "hmac",
-				    "hmac %llX ", ntohl(tlv->hmackeyid));
-	}
+	if (sr_has_hmac(srh))
+		print_srh_hmac(srh);
 }
 
 static const char *seg6_mode_types[] = {

This is a rewrite with sizeof (the helper is just for the sake of
readability). It is not meant to change what the code does.

If you like this approach and think it is worth it, I can send a patch
for iproute2.

Ciao,
Andrea
